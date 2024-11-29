// splash_screen_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:dartz/dartz.dart';
import 'package:satourz/features/common/splash_screen/domain/use_cases/splash_uc.dart';
part 'splash_screen_state.dart';

class SplashScreenCubit extends Cubit<SplashScreenState> {
  final SplashUseCase splashUseCase;

  SplashScreenCubit({required this.splashUseCase}) : super(SplashScreenInitial());

  Future<void> checkForInitialData() async {
    emit(SplashScreenLoading());

     await Future.delayed(const Duration(seconds: 2));

    final result = await splashUseCase.execute();

    result.fold(
          (failure) => emit(SplashScreenFailure(message: failure.massage)),
          (success) => emit(SplashScreenSuccess()),
    );
  }
}
