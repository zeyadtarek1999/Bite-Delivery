import 'package:bakeDelivary/features/profile/domain/entities/profile_entity.dart';

class ProfileModel extends ProfileEntity {
  ProfileModel({
    required int id,
    required String name,
    required String email,
    required String phone,
    required String role,
    int? branchId,
    String? branchName,
  }) : super(
    id: id,
    name: name,
    email: email,
    phone: phone,
    role: role,
    branchId: branchId,
    branchName: branchName,
  );

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final user = json['data']['user'];
    final branch = json['data']['branch'];
    final role = json['data']['role'];

    return ProfileModel(
      id: user['id'] ?? 0,
      name: user['name'] ?? '',
      email: user['email'] ?? '',
      phone: user['phone'] ?? '',
      role: role ?? '',
      branchId: branch?['id'],
      branchName: branch?['name'],
    );
  }

  ProfileEntity toEntity() {
    return ProfileEntity(
      id: id,
      name: name,
      email: email,
      phone: phone,
      role: role,
      branchId: branchId,
      branchName: branchName,
    );
  }
}
