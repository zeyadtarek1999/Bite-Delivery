import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'profile_tourist_state.dart';

class ProfileTouristCubit extends Cubit<ProfileTouristState> {
  ProfileTouristCubit() : super(ProfileTouristInitial());

  void loadProfile() {
    emit(ProfileTouristLoading());
    Future.delayed(Duration(seconds: 1), () {
      emit(ProfileTouristLoaded(
        name: "مازن البصري",
        email: "mazenyousery28@gmail.com",
        phoneNumber: "0533440867",
        notificationsEnabled: true,
        language: "عـر",
        isPasswordVisible: false,
      ));
    });
  }

  void togglePasswordVisibility() {
    if (state is ProfileTouristLoaded) {
      final currentState = state as ProfileTouristLoaded;
      emit(currentState.copyWith(isPasswordVisible: !currentState.isPasswordVisible));
    }
  }

  void toggleNotifications(bool value) {
    if (state is ProfileTouristLoaded) {
      final currentState = state as ProfileTouristLoaded;
      emit(currentState.copyWith(notificationsEnabled: value));
    }
  }

  void setLanguage(BuildContext context) {
    if (state is ProfileTouristLoaded) {
      final currentState = state as ProfileTouristLoaded;
      final currentLocale = context.locale;
      String newLanguage;

      if (currentLocale == const Locale('en')) {
        context.setLocale(const Locale('ar'));
        newLanguage = "عـر";
      } else {
        context.setLocale(const Locale('en'));
        newLanguage = "EN";
      }

      emit(currentState.copyWith(language: newLanguage));
    }
  }
}
