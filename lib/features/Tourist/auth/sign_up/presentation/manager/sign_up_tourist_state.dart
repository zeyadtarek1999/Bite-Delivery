part of 'sign_up_tourist_cubit.dart';

@immutable
abstract class SignUpTouristState {}

class SignUpTouristInitial extends SignUpTouristState {}

class SignUpTouristPasswordVisibilityChanged extends SignUpTouristState {}

class SignUpTouristConfirmPasswordVisibilityChanged extends SignUpTouristState {}

class SignUpTouristPasswordValidated extends SignUpTouristState {
  final bool isLengthValid;
  final bool isUpperCaseValid;
  final bool isNumberValid;
  final bool isPasswordValid;
  final bool rememberMe;

  SignUpTouristPasswordValidated({
    required this.isLengthValid,
    required this.isUpperCaseValid,
    required this.isNumberValid,
    required this.isPasswordValid,
    required this.rememberMe,
  });
}

class SignUpTouristRememberMeChanged extends SignUpTouristState {
  final bool rememberMe;

  SignUpTouristRememberMeChanged(this.rememberMe);
}

class SignUpTouristLoading extends SignUpTouristState {}

class SignUpTouristSuccess extends SignUpTouristState {
  final SignUpEntity signUpEntity;

  SignUpTouristSuccess(this.signUpEntity);
}

class SignUpTouristError extends SignUpTouristState {
  final String message;

  SignUpTouristError(this.message);
}