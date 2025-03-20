// sign_up_entity.dart
class SignUpEntity {
  final String msg;
  final SignUpData data;

  SignUpEntity({
    required this.msg,
    required this.data,
  });

  // Add toEntity method to convert the SignUpEntity to a map
  Map<String, dynamic> toJson() {
    return {
      'msg': msg,
      'data': data.toJson(),  // Convert SignUpData to JSON
    };
  }
}

class SignUpData {
  final SignUpUser user;

  SignUpData({required this.user});

  // Add toEntity method to convert SignUpData entity to a model
  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),  // Convert SignUpUser to JSON
    };
  }

  // toEntity for converting entity to domain model
  SignUpData toEntity() {
    return SignUpData(user: this.user);
  }
}

class SignUpUser {
  final String name;
  final String fName;
  final String lName;
  final String userType;
  final String phone;
  final String updatedAt;
  final String createdAt;
  final int userId;
  final String token;

  SignUpUser({
    required this.name,
    required this.fName,
    required this.lName,
    required this.userType,
    required this.phone,
    required this.updatedAt,
    required this.createdAt,
    required this.userId,
    required this.token,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'f_name': fName,
      'l_name': lName,
      'user_type': userType,
      'phone': phone,
      'updated_at': updatedAt,
      'created_at': createdAt,
      'user_id': userId,
      'token': token,
    };
  }
}
