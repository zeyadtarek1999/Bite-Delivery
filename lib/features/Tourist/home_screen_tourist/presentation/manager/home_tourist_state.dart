part of 'home_tourist_cubit.dart';

class HomeTouristState {
  final List<bool> isAnimatedList;
  final List<Map<String, String>> places;

  HomeTouristState({
    required this.isAnimatedList,
    required this.places,
  });

  HomeTouristState copyWith({
    List<bool>? isAnimatedList,
    List<Map<String, String>>? places,
  }) {
    return HomeTouristState(
      isAnimatedList: isAnimatedList ?? this.isAnimatedList,
      places: places ?? this.places,
    );
  }
}
