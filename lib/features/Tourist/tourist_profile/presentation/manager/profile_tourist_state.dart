part of 'profile_tourist_cubit.dart';

@immutable
sealed class ProfileTouristState {}

final class ProfileTouristInitial extends ProfileTouristState {}

final class ProfileTouristLoading extends ProfileTouristState {}

final class ProfileTouristLoaded extends ProfileTouristState {
  final String name;
  final String email;
  final String phoneNumber;
  final bool notificationsEnabled;
  final String language;
  final bool isPasswordVisible; // New property added

  ProfileTouristLoaded({
    required this.name,
    required this.email,
    required this.phoneNumber,
    this.notificationsEnabled = true,
    this.language = "عـر",
    this.isPasswordVisible = false,
  });

  ProfileTouristLoaded copyWith({
    String? name,
    String? email,
    String? phoneNumber,
    bool? notificationsEnabled,
    String? language,
    bool? isPasswordVisible,
  }) {
    return ProfileTouristLoaded(
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      language: language ?? this.language,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible, // Update visibility
    );
  }
}
