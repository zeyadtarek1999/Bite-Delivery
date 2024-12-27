part of 'sign_in_cubit.dart';

@immutable
abstract class SignInState {}

class SignInTouristInitial extends SignInState {}

class SignInTouristPasswordVisibilityChanged extends SignInState {}

class SignInTouristConfirmPasswordVisibilityChanged extends SignInState {}

class SignInTouristPasswordValidated extends SignInState {
  final bool isLengthValid;
  final bool isUpperCaseValid;
  final bool isNumberValid;
  final bool isPasswordValid;
  final bool rememberMe;

  SignInTouristPasswordValidated({
    required this.isLengthValid,
    required this.isUpperCaseValid,
    required this.isNumberValid,
    required this.isPasswordValid,
    required this.rememberMe,
  });
}

class SignInTouristRememberMeChanged extends SignInState {
  final bool rememberMe;

  SignInTouristRememberMeChanged(this.rememberMe);
}
