 import 'package:dartz/dartz.dart';
import 'package:satourz/features/Tourist/auth/sign_up/domain/entities/sign_up_entity.dart';
import 'package:satourz/core/error/failures.dart';

abstract class SignUpRepository {
  Future<Either<Failure, SignUpEntity>> signUp({
    required String fName,
    required String lName,
    required String phone,
    required String password,
    required String passwordConfirmation,
    required String userType,
  });
}
