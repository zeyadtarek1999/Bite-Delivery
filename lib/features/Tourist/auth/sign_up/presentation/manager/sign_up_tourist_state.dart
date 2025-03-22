part of 'sign_up_tourist_cubit.dart';


@immutable
class SignUpTouristState {
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final bool isPasswordValidLength;
  final bool isPasswordValidUpperCase;
  final bool isPasswordValidNumber;
  final bool isPasswordValid;
  final bool arePasswordsMatching;
  final bool rememberMe;
  final bool isLoading;
  final SignUpEntity? signUpEntity;
  final String? errorMessage;

  SignUpTouristState({
    this.isPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
    this.isPasswordValidLength = false,
    this.isPasswordValidUpperCase = false,
    this.isPasswordValidNumber = false,
    this.isPasswordValid = false,
    this.arePasswordsMatching = true,
    this.rememberMe = false,
    this.isLoading = false,
    this.signUpEntity,
    this.errorMessage,
  });

  SignUpTouristState copyWith({
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
    bool? isPasswordValidLength,
    bool? isPasswordValidUpperCase,
    bool? isPasswordValidNumber,
    bool? isPasswordValid,
    bool? arePasswordsMatching,
    bool? rememberMe,
    bool? isLoading,
    SignUpEntity? signUpEntity,
    String? errorMessage,
  }) {
    return SignUpTouristState(
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isConfirmPasswordVisible: isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      isPasswordValidLength: isPasswordValidLength ?? this.isPasswordValidLength,
      isPasswordValidUpperCase: isPasswordValidUpperCase ?? this.isPasswordValidUpperCase,
      isPasswordValidNumber: isPasswordValidNumber ?? this.isPasswordValidNumber,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      arePasswordsMatching: arePasswordsMatching ?? this.arePasswordsMatching,
      rememberMe: rememberMe ?? this.rememberMe,
      isLoading: isLoading ?? this.isLoading,
      signUpEntity: signUpEntity ?? this.signUpEntity,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class SignUpTouristInitial extends SignUpTouristState {
  SignUpTouristInitial() : super(isLoading: false);
}


class SignUpTouristSuccess extends SignUpTouristState {
  SignUpTouristSuccess(SignUpEntity signUpEntity) : super(signUpEntity: signUpEntity);
}

class SignUpTouristError extends SignUpTouristState {
  SignUpTouristError(String errorMessage) : super(errorMessage: errorMessage);
}
