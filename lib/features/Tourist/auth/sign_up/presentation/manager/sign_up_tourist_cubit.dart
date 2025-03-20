import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:satourz/features/Tourist/auth/sign_up/domain/entities/sign_up_entity.dart';
import 'package:satourz/features/Tourist/auth/sign_up/domain/use_cases/sign_up_uc.dart';
part 'sign_up_tourist_state.dart';

class SignUpTouristCubit extends Cubit<SignUpTouristState> {


  final SignUpUseCase signUpUseCase;


  final TextEditingController phoneController = TextEditingController();
   final TextEditingController otpController = TextEditingController();
   final GlobalKey<FormState> formKey = GlobalKey<FormState>();
   final TextEditingController passwordController = TextEditingController();
   final TextEditingController confirmPasswordController =
   TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();

  SignUpEntity? signUpEntity;

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool rememberMe = false;

  bool isPasswordValidLength = false;
  bool isPasswordValidUpperCase = false;
  bool isPasswordValidNumber = false;
  bool isPasswordValid = false;
    bool arePasswordsMatching = true;
  SignUpTouristCubit({required this.signUpUseCase}) : super(SignUpTouristInitial());
   bool validateForm() {
      if (formKey.currentState != null && formKey.currentState!.validate()) {
       return true;
     }
     return false;
   }

   void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    _emitValidatedState();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    _emitValidatedState();
  }

  void toggleRememberMe(bool value) {
    if (rememberMe != value) {
      rememberMe = value;
      _emitValidatedState();
    }
  }
   bool _hasPasswordValidationChanged(
       bool newLengthValid,
       bool newUpperCaseValid,
       bool newNumberValid,
       bool newPasswordValid,
       ) {
     return isPasswordValidLength != newLengthValid ||
         isPasswordValidUpperCase != newUpperCaseValid ||
         isPasswordValidNumber != newNumberValid ||
         isPasswordValid != newPasswordValid;
   }

   /// Validates the password and updates the validation state.
   void validatePassword(String password) {
     final newLengthValid = password.length >= 8;
     final newUpperCaseValid = RegExp(r'^(?=.*[A-Z])').hasMatch(password);
     final newNumberValid = RegExp(r'^(?=.*\d)').hasMatch(password);
     final newPasswordValid =
         newLengthValid && newUpperCaseValid && newNumberValid;

     if (_hasPasswordValidationChanged(
       newLengthValid,
       newUpperCaseValid,
       newNumberValid,
       newPasswordValid,
     )) {
       isPasswordValidLength = newLengthValid;
       isPasswordValidUpperCase = newUpperCaseValid;
       isPasswordValidNumber = newNumberValid;
       isPasswordValid = newPasswordValid;
       validatePasswordMatch();
       _emitValidatedState();
     }
   }
   void validatePasswordMatch() {
     arePasswordsMatching =
         passwordController.text == confirmPasswordController.text;
     _emitValidatedState();
   }

   void _emitValidatedState() {
    emit(SignUpTouristPasswordValidated(
      isLengthValid: isPasswordValidLength,
      isUpperCaseValid: isPasswordValidUpperCase,
      isNumberValid: isPasswordValidNumber,
      isPasswordValid: isPasswordValid,
      rememberMe: rememberMe,
    ));
  }

  Future<void> signUp() async {
    emit(SignUpTouristLoading());

     if (!validateForm()) {
      emit(SignUpTouristError("Please fill in all the required fields"));
      return;
    }

    final result = await signUpUseCase.call(
      fName: firstNameController.text,
      lName: lastNameController.text,
      phone: phoneController.text,
      password: passwordController.text,
      passwordConfirmation: confirmPasswordController.text,
      userType: "user", ///tourist
    );

    result.fold(
          (failure) {
        emit(SignUpTouristError(failure.massage));
      },
          (signUpEntity) {
         this.signUpEntity = signUpEntity;
        emit(SignUpTouristSuccess(signUpEntity));
      },
    );
  }

  @override
  Future<void> close() {
    phoneController.dispose();
    otpController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    return super.close();
  }
}
