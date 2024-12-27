import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/generated/locale_keys.g.dart';

class AppValidator {
  static noValidation() {
    return null;
  }

  static String? emailValidation(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.enterYourEmail.tr();  
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return LocaleKeys.enterValidEmail.tr();  
    }
    return null;
  }

  static String? passwordValidation(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.enterYourPassword.tr();  
    }
    if (value.length < 8) {
      return LocaleKeys.passwordAtLeast8.tr();  
    }
    if (!RegExp(r'^(?=.*[A-Z])').hasMatch(value)) {
      return LocaleKeys.passwordMustHaveUpperCase.tr();  
    }
    if (!RegExp(r'^(?=.*\d)').hasMatch(value)) {
      return LocaleKeys.passwordMustHaveNumber.tr();  
    }
    return null;
  }


  static String? phoneValidation(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.enterPhoneNumber.tr();
    }

    // Regex to validate Saudi Arabian phone numbers without +966 prefix
    final saudiPhoneRegex = RegExp(r'^(?:0)(5\d{8})$');

    // Check if the phone number matches the expected pattern
    if (!saudiPhoneRegex.hasMatch(value)) {
      return LocaleKeys.enterValidNumber.tr();
    }

    return null;
  }



  static String? nameValidation(String? name) {
    if (name == null || name.isEmpty) {
      return 'LocaleKeys.nameRequired.tr()';
    }
    return null;
  }

  static String? addressValidation(String? address) {
    if (address == null || address.isEmpty) {
      return 'LocaleKeys.addressRequired.tr()';
    }
    return null;
  }

  static String? zipCodeValidation(String? zipCode) {
    if (zipCode == null || zipCode.isEmpty) {
      return 'LocaleKeys.zipCodeRequired.tr()';
    }
    if (!RegExp(r'^\d{5}(-\d{4})?$').hasMatch(zipCode)) {
      return 'LocaleKeys.enterValidZipCode.tr()';
    }
    return null;
  }
}
