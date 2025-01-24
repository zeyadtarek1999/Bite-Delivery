part of 'home_layout_guide_cubit.dart';

@immutable
abstract class HomeLayoutGuideState {}

class HomeLayoutGuideInitial extends HomeLayoutGuideState {}

class HomeLayoutGuidePageChanged extends HomeLayoutGuideState {
  final int currentIndex;

  HomeLayoutGuidePageChanged(this.currentIndex);
}
