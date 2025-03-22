import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:satourz/features/Tourist/auth/sign_up/domain/entities/sign_up_entity.dart';
import 'package:satourz/features/Tourist/auth/sign_up/domain/use_cases/sign_up_uc.dart';

import '../../../../../../generated/locale_keys.g.dart';

part 'sign_up_tourist_state.dart';

// SignUpTouristCubit.dart

class SignUpTouristCubit extends Cubit<SignUpTouristState> {
  final SignUpUseCase signUpUseCase;

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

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

  // Toggle Password Visibility
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(state.copyWith(isPasswordVisible: isPasswordVisible)); // Use copyWith to update state
  }

  // Toggle Confirm Password Visibility
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    emit(state.copyWith(isConfirmPasswordVisible: isConfirmPasswordVisible)); // Use copyWith to update state
  }

  // Toggle Remember Me Checkbox
  void toggleRememberMe(bool value) {
    if (rememberMe != value) {
      rememberMe = value;
      emit(state.copyWith(rememberMe: rememberMe)); // Use copyWith to update state
    }
  }

  // Password Validation on Change
  void validatePassword(String password) {
    final newLengthValid = password.length >= 8;
    final newUpperCaseValid = RegExp(r'^(?=.*[A-Z])').hasMatch(password);
    final newNumberValid = RegExp(r'^(?=.*\d)').hasMatch(password);
    final newPasswordValid = newLengthValid && newUpperCaseValid && newNumberValid;

    // Update local validation variables
    isPasswordValidLength = newLengthValid;
    isPasswordValidUpperCase = newUpperCaseValid;
    isPasswordValidNumber = newNumberValid;
    isPasswordValid = newPasswordValid;

    validatePasswordMatch();

    emit(state.copyWith(
      isPasswordValidLength: isPasswordValidLength,
      isPasswordValidUpperCase: isPasswordValidUpperCase,
      isPasswordValidNumber: isPasswordValidNumber,
      isPasswordValid: isPasswordValid,
      arePasswordsMatching: arePasswordsMatching,
    ));
  }

  // Validate Password Match on Change
  void validatePasswordMatch() {
    arePasswordsMatching = passwordController.text.trim() == confirmPasswordController.text.trim();

    emit(state.copyWith(
      isPasswordValidLength: isPasswordValidLength,
      isPasswordValidUpperCase: isPasswordValidUpperCase,
      isPasswordValidNumber: isPasswordValidNumber,
      isPasswordValid: isPasswordValid,
      arePasswordsMatching: arePasswordsMatching,
    ));
  }

  // Sign Up Process
  Future<void> signUp(BuildContext context) async {
    emit(state.copyWith(isLoading: true));

    List<String> validationErrors = [];

    if (firstNameController.text.isEmpty) {
      validationErrors.add(LocaleKeys.enterYourFirstName.tr());
    }
    if (lastNameController.text.isEmpty) {
      validationErrors.add(LocaleKeys.enterYourLastName.tr());
    }

    if (passwordController.text.isEmpty) {
      validationErrors.add(LocaleKeys.enterYourPassword.tr());
    }
    if (confirmPasswordController.text.isEmpty) {
      validationErrors.add(LocaleKeys.enterYourConfirmPassword.tr());
    }
    if (passwordController.text != confirmPasswordController.text) {
      validationErrors.add(LocaleKeys.passwordsDoNotMatch.tr());
    }

    if (validationErrors.isNotEmpty) {
      String errorMessage = validationErrors.join("\n");

      emit(state.copyWith(isLoading: false, errorMessage: errorMessage));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage)),
      );
      return;
    }

    final result = await signUpUseCase.call(
      fName: firstNameController.text,
      lName: lastNameController.text,
      phone: phoneController.text,
      password: passwordController.text,
      passwordConfirmation: confirmPasswordController.text,
      userType: "user", // tourist
    );

    result.fold(
          (failure) {
        emit(state.copyWith(isLoading: false, errorMessage: failure.massage)); // Handle error
      },
          (signUpEntity) {
         emit(state.copyWith(isLoading: false, signUpEntity: signUpEntity)); // Handle success
      },
    );
  }

  @override
  Future<void> close() {
    phoneController.dispose();
    otpController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}
