import 'dart:developer';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:satourz/core/helpers/saudi_cities.dart';

part 'sign_up_guide_state.dart';

class SignUpGuideCubit extends Cubit<SignUpGuideState> {
  SignUpGuideCubit() : super(SignUpGuideInitial());

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  /// File variables for each requirement
  File? tourismLicenseFile;
  File? drivingLicenseFile;
  File? personalPhotoFile;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<FormState> formKeyPhone = GlobalKey<FormState>();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool rememberMe = false;

  bool isPasswordValidLength = false;
  bool isPasswordValidUpperCase = false;
  bool isPasswordValidNumber = false;
  bool isPasswordValid = false;
  bool arePasswordsMatching = true;

  List<String> filteredCities = List.from(SaudiCitiesHelper.allCities);
  String? selectedCity;

  /// Validates the form.
  bool validateForm() {
    return formKey.currentState?.validate() ?? false;
  }

  bool validateFormPhone() {
    return formKeyPhone.currentState?.validate() ?? false;
  }

  /// Toggles password visibility.
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    _emitValidatedState();
  }

  /// Toggles confirm password visibility.
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    _emitValidatedState();
  }

  /// Toggles the remember me option.
  void toggleRememberMe(bool value) {
    if (rememberMe != value) {
      rememberMe = value;
      _emitValidatedState();
    }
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

  /// Validates if the password and confirm password match.
  void validatePasswordMatch() {
    arePasswordsMatching =
        passwordController.text == confirmPasswordController.text;
    _emitValidatedState();
  }

  /// Filters cities based on the user's query.
  void filterCities(String query) {
    if (query.isEmpty) {
      filteredCities = List.from(SaudiCitiesHelper.allCities);
    } else {
      filteredCities = SaudiCitiesHelper.allCities
          .where((city) => city.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    emit(SignUpGuideFilteredCities(filteredCities));
  }

  /// Sets the selected city.
  void selectCity(String city) {
    selectedCity = city;
    emit(CityDropdownSelected(city));
  }

  @override
  Future<void> close() {
    phoneController.dispose();
    confirmPasswordController.dispose();
    passwordController.dispose();
    otpController.dispose();
    return super.close();
  }

  /// Emits a validated state.
  void _emitValidatedState() {
    emit(SignUpGuidePasswordValidated(
      isLengthValid: isPasswordValidLength,
      isUpperCaseValid: isPasswordValidUpperCase,
      isNumberValid: isPasswordValidNumber,
      isPasswordValid: isPasswordValid,
      rememberMe: rememberMe,
    ));
  }

  /// Validates all fields before submitting.
  bool validateAllFields() {
    validatePassword(passwordController.text);
    validatePasswordMatch();

    return validateForm() && isPasswordValid && arePasswordsMatching;
  }

  /// Checks if password validation state has changed.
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

  void pickTourismLicense() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );

      if (result != null && result.files.single.path != null) {
        tourismLicenseFile = File(result.files.single.path!);
        emit(SignUpGuideFilePicked(result.files.single.name));
        validateAllFiles();

        log("Tourism license selected: ${tourismLicenseFile!.path}");
      }
    } catch (e) {
      log("Error picking tourism license: $e");
      emit(SignUpGuideFilePickError("Error picking tourism license."));
    }
  }

  void pickDrivingLicense() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );

      if (result != null && result.files.single.path != null) {
        drivingLicenseFile = File(result.files.single.path!);
        emit(SignUpGuideFilePicked(result.files.single.name));
        validateAllFiles();

        log("Driving license selected: ${drivingLicenseFile!.path}");
      }
    } catch (e) {
      log("Error picking driving license: $e");
      emit(SignUpGuideFilePickError("Error picking Driving license."));
    }
  }

  void pickPersonalPhoto() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png'],
      );

      if (result != null && result.files.single.path != null) {
        personalPhotoFile = File(result.files.single.path!);
        emit(SignUpGuideFilePicked(result.files.single.name));
        validateAllFiles();

        log("Personal photo selected: ${personalPhotoFile!.path}");
      }
    } catch (e) {
      log("Error picking personal photo: $e");
      emit(SignUpGuideFilePickError("Error picking PersonalPhoto."));
    }
  }

  /// Validates individual files
  bool validateIndividualFiles() {
    if (tourismLicenseFile == null) {
      log("Tourism license not selected.");
      return false;
    }
    if (drivingLicenseFile == null) {
      log("Driving license not selected.");
      return false;
    }
    if (personalPhotoFile == null) {
      log("Personal photo not selected.");
      return false;
    }
    return true;
  }

  bool validateTourismLicense() {
    if (tourismLicenseFile == null) {
      log("Tourism license not selected.");
      return false;
    }
    return true;
  }

  bool validateDrivingLicense() {
    if (drivingLicenseFile == null) {
      log("Driving license not selected.");
      return false;
    }
    return true;
  }

  bool validatePersonalPhoto() {
    if (personalPhotoFile == null) {
      log("Personal photo not selected.");
      return false;
    }
    return true;
  }

  /// Validates all files
  bool validateAllFiles() {
    bool isValid = tourismLicenseFile != null &&
        drivingLicenseFile != null &&
        personalPhotoFile != null;

    if (isValid) {
      emit(SignUpGuideFilesValidated(isValid: true));
    } else {
      emit(SignUpGuideFilesValidated(isValid: false));
      log("Some files are missing.");
    }

    return isValid;
  }
}
