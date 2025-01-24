part of 'home_guide_cubit.dart';

@immutable
abstract class HomeGuideState {}

class HomeGuideInitial extends HomeGuideState {}

class HomeGuideLoading extends HomeGuideState {}

class HomeGuideLoaded extends HomeGuideState {
  final List<Map<String, dynamic>> orders;
  final bool isActive;

  HomeGuideLoaded({required this.orders, required this.isActive});
}
