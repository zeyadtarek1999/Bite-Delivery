import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'sign_up_tourist_state.dart';

class SignUpTouristCubit extends Cubit<SignUpTouristState> {
  SignUpTouristCubit() : super(SignUpTouristInitial()) {
     emit(SignUpTouristPasswordValidated(
      isLengthValid: false,
      isUpperCaseValid: false,
      isNumberValid: false,
      isPasswordValid: false,
      rememberMe: _rememberMe,
    ));
  }

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _rememberMe = false;

  bool get isPasswordVisible => _isPasswordVisible;
  bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;
  bool get rememberMe => _rememberMe;

  bool _isPasswordValidLength = false;
  bool _isPasswordValidUpperCase = false;
  bool _isPasswordValidNumber = false;
  bool _isPasswordValid = false;

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    emit(SignUpTouristPasswordValidated(
      isLengthValid: _isPasswordValidLength,
      isUpperCaseValid: _isPasswordValidUpperCase,
      isNumberValid: _isPasswordValidNumber,
      isPasswordValid: _isPasswordValid,
      rememberMe: _rememberMe,
    ));
  }

  void toggleConfirmPasswordVisibility() {
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    emit(SignUpTouristPasswordValidated(
      isLengthValid: _isPasswordValidLength,
      isUpperCaseValid: _isPasswordValidUpperCase,
      isNumberValid: _isPasswordValidNumber,
      isPasswordValid: _isPasswordValid,
      rememberMe: _rememberMe,
    ));
  }


   void toggleRememberMe(bool value) {
    _rememberMe = value;
    emit(SignUpTouristPasswordValidated(
      isLengthValid: _isPasswordValidLength,
      isUpperCaseValid: _isPasswordValidUpperCase,
      isNumberValid: _isPasswordValidNumber,
      isPasswordValid: _isPasswordValid,
      rememberMe: _rememberMe,
    ));
  }

   void validatePassword(String password) {
    _isPasswordValidLength = password.length >= 8;
    _isPasswordValidUpperCase = RegExp(r'^(?=.*[A-Z])').hasMatch(password);
    _isPasswordValidNumber = RegExp(r'^(?=.*\d)').hasMatch(password);
    _isPasswordValid = _isPasswordValidLength && _isPasswordValidUpperCase && _isPasswordValidNumber;

    emit(SignUpTouristPasswordValidated(
      isLengthValid: _isPasswordValidLength,
      isUpperCaseValid: _isPasswordValidUpperCase,
      isNumberValid: _isPasswordValidNumber,
      isPasswordValid: _isPasswordValid,
      rememberMe: _rememberMe,
    ));
  }
}
