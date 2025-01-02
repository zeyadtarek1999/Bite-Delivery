import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'home_tourist_state.dart';

class HomeTouristCubit extends Cubit<HomeTouristState> {
  HomeTouristCubit()
      : super(
    HomeTouristState(
      isAnimatedList: List.generate(3, (_) => false),
      places: [
        {'title': 'البوليفارد', 'image': 'https://via.placeholder.com/150/1'},
        {'title': 'الدرعية', 'image': 'https://via.placeholder.com/150/2'},
        {'title': 'ZOO الرياض', 'image': 'https://via.placeholder.com/150/3'},
        {'title': 'شارع التحلية', 'image': 'https://via.placeholder.com/150/4'},
      ],
    ),
  ) {
    _startAnimationLoop();
  }

  final List<Map<String, String>> _allPlaces = [
    {'title': 'البوليفارد', 'image': 'https://via.placeholder.com/150/1'},
    {'title': 'الدرعية', 'image': 'https://via.placeholder.com/150/2'},
    {'title': 'ZOO الرياض', 'image': 'https://via.placeholder.com/150/3'},
    {'title': 'شارع التحلية', 'image': 'https://via.placeholder.com/150/4'},
  ];

  Future<void> _animateDots() async {
    final List<bool> newAnimatedList = List.generate(3, (_) => false);

    for (int i = 0; i < 3; i++) {
      await Future.delayed(const Duration(milliseconds: 500));
      if (isClosed) return;
      newAnimatedList[i] = true;
      emit(state.copyWith(isAnimatedList: List.from(newAnimatedList)));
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
    if (isClosed) return;
    emit(state.copyWith(isAnimatedList: List.generate(3, (_) => false)));
    _animateDots();
  }

  void search(String query) {
    if (query.isEmpty) {
      emit(state.copyWith(places: _allPlaces));
    } else {
      final filteredPlaces = _allPlaces
          .where((place) =>
          place['title']!.toLowerCase().contains(query.toLowerCase()))
          .toList();
      emit(state.copyWith(places: filteredPlaces));
    }
  }
}
