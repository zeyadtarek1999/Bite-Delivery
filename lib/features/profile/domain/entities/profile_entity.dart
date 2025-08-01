class ProfileEntity {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String role;
  final int? branchId;
  final String? branchName;

  ProfileEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.branchId,
    this.branchName,
  });
}
