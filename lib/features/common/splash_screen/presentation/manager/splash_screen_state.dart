// splash_screen_state.dart
part of 'splash_screen_cubit.dart';

@immutable
abstract class SplashScreenState {}

class SplashScreenInitial extends SplashScreenState {}

class SplashScreenLoading extends SplashScreenState {}

class SplashScreenFailure extends SplashScreenState {
  final String message;

  SplashScreenFailure({required this.message});

  List<Object> get props => [message];
}

class SplashScreenSuccess extends SplashScreenState {}
