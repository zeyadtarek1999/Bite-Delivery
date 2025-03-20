// sign_up_model.dart
import 'package:satourz/features/Tourist/auth/sign_up/domain/entities/sign_up_entity.dart';

class SignUpModel extends SignUpEntity {
  SignUpModel({
    required super.msg,
    required super.data,
  });

  factory SignUpModel.fromJson(Map<String, dynamic> json) {
    return SignUpModel(
      msg: json['msg'],
       data: SignUpDataModel.fromJson(json['data']).toEntity(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'msg': msg,
      'data': data.toJson(),  // Serialize the SignUpData (Entity) to JSON
    };
  }
}

class SignUpDataModel {
  final SignUpUserModel user;

  SignUpDataModel({required this.user});

  factory SignUpDataModel.fromJson(Map<String, dynamic> json) {
    return SignUpDataModel(
      user: SignUpUserModel.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),  // Serialize the SignUpUserModel to JSON
    };
  }

  // Convert the model to entity
  SignUpData toEntity() {
    return SignUpData(user: this.user.toEntity());  // Convert SignUpUserModel to SignUpUser (Entity)
  }
}


class SignUpUserModel {
  final String name;
  final String fName;
  final String lName;
  final String userType;
  final String phone;
  final String updatedAt;
  final String createdAt;
  final int userId;
  final String token;

  SignUpUserModel({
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

  factory SignUpUserModel.fromJson(Map<String, dynamic> json) {
    return SignUpUserModel(
      name: json['name'],
      fName: json['f_name'],
      lName: json['l_name'],
      userType: json['user_type'],
      phone: json['phone'],
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
      userId: json['user_id'],
      token: json['token'],
    );
  }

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

  // Convert model to entity
  SignUpUser toEntity() {
    return SignUpUser(
      name: this.name,
      fName: this.fName,
      lName: this.lName,
      userType: this.userType,
      phone: this.phone,
      updatedAt: this.updatedAt,
      createdAt: this.createdAt,
      userId: this.userId,
      token: this.token,
    );
  }
}
