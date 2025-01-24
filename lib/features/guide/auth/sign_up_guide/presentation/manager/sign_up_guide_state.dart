part of 'sign_up_guide_cubit.dart';

@immutable
abstract class SignUpGuideState {}

class SignUpGuideInitial extends SignUpGuideState {}

class SignUpGuidePasswordVisibilityChanged extends SignUpGuideState {}

class SignUpGuideConfirmPasswordVisibilityChanged extends SignUpGuideState {}

class SignUpGuidePasswordValidated extends SignUpGuideState {
  final bool isLengthValid;
  final bool isUpperCaseValid;
  final bool isNumberValid;
  final bool isPasswordValid;
  final bool rememberMe;

  SignUpGuidePasswordValidated({
    required this.isLengthValid,
    required this.isUpperCaseValid,
    required this.isNumberValid,
    required this.isPasswordValid,
    required this.rememberMe,
  });
}
class CityDropdownSelected extends SignUpGuideState {
  final String city;

  CityDropdownSelected(this.city);
}
class SignUpGuideRememberMeChanged extends SignUpGuideState {
  final bool rememberMe;

  SignUpGuideRememberMeChanged(this.rememberMe);
}

class SignUpGuideFilteredCities extends SignUpGuideState {
  final List<String> filteredCities;

  SignUpGuideFilteredCities(this.filteredCities);
}


/// File Handling States
class SignUpGuideFilePicked extends SignUpGuideState {
  final String fileName;

  SignUpGuideFilePicked(this.fileName);
}

class SignUpGuideFilePickError extends SignUpGuideState {
  final String error;

  SignUpGuideFilePickError(this.error);
}

/// Validation States for Individual Files
class SignUpGuideTourismLicenseValid extends SignUpGuideState {}

class SignUpGuideDrivingLicenseValid extends SignUpGuideState {}

class SignUpGuidePersonalPhotoValid extends SignUpGuideState {}

/// State for when all files are validated
class SignUpGuideAllFilesValidated extends SignUpGuideState {
  final bool areAllFilesValid;

  SignUpGuideAllFilesValidated(this.areAllFilesValid);
}
class SignUpGuideFilesValidated extends SignUpGuideState {
  final bool isValid;

  SignUpGuideFilesValidated({required this.isValid});
}
