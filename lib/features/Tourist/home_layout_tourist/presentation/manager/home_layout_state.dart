part of 'home_layout_cubit.dart';

@immutable
abstract class HomeLayoutState {}

class HomeLayoutInitial extends HomeLayoutState {}

class HomeLayoutPageChanged extends HomeLayoutState {
  final int currentIndex;

  HomeLayoutPageChanged(this.currentIndex);
}
