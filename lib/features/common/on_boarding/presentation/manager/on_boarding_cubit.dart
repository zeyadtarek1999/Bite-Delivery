import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'on_boarding_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingState> {
  OnBoardingCubit() : super(OnBoardingInitial());

  int currentPage = 0;

  void nextPage() {
    if (currentPage < 2) {
      currentPage++;
      emit(OnBoardingPageChanged(currentPage));
    }
  }

  void previousPage() {
    if (currentPage > 0) {
      currentPage--;
      emit(OnBoardingPageChanged(currentPage));
    }
  }

  void resetOnboarding() {
    currentPage = 0;
    emit(OnBoardingInitial());
  }
}
