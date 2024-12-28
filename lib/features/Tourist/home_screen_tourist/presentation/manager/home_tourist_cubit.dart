import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'home_tourist_state.dart';

class HomeTouristCubit extends Cubit<HomeTouristState> {

  HomeTouristCubit( )
      : super(HomeTouristState(isAnimatedList: List.generate(3, (_) => false))) {
    _startAnimationLoop();
  }

  Future<void> _animateDots() async {
    final List<bool> newAnimatedList = List.generate(3, (_) => false);

    // Sequentially animate dots
    for (int i = 0; i < 3; i++) {
      await Future.delayed(const Duration(milliseconds: 500));
      newAnimatedList[i] = true;
      emit(HomeTouristState(isAnimatedList: List.from(newAnimatedList)));
    }
  }

  void _startAnimationLoop() {
    _animateDots();
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 5));
      resetAndAnimateDots();
      return true;
    });
  }

  void resetAndAnimateDots() {
    emit(HomeTouristState(isAnimatedList: List.generate(3, (_) => false)));
    _animateDots();
  }
}
