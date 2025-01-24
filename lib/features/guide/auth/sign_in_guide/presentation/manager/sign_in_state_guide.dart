part of 'sign_in_cubit_guide.dart';

@immutable
abstract class SignInGuideState {}

class SignInGuideInitial extends SignInGuideState {}

class SignInGuidePasswordVisibilityChanged extends SignInGuideState {}

class SignInGuideConfirmPasswordVisibilityChanged extends SignInGuideState {}

class SignInGuidePasswordValidated extends SignInGuideState {
  final bool isLengthValid;
  final bool isUpperCaseValid;
  final bool isNumberValid;
  final bool isPasswordValid;
  final bool rememberMe;

  SignInGuidePasswordValidated({
    required this.isLengthValid,
    required this.isUpperCaseValid,
    required this.isNumberValid,
    required this.isPasswordValid,
    required this.rememberMe,
  });
}

class SignInGuideRememberMeChanged extends SignInGuideState {
  final bool rememberMe;

  SignInGuideRememberMeChanged(this.rememberMe);
}
