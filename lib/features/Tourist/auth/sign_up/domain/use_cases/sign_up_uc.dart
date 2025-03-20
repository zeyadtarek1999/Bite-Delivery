import 'package:dartz/dartz.dart';
import 'package:satourz/features/Tourist/auth/sign_up/domain/entities/sign_up_entity.dart';
import 'package:satourz/core/error/failures.dart';
import 'package:satourz/features/Tourist/auth/sign_up/domain/repositories/sign_up_repository.dart';

class SignUpUseCase {
  final SignUpRepository repository;

  SignUpUseCase({required this.repository});

  Future<Either<Failure, SignUpEntity>> call({
    required String fName,
    required String lName,
    required String phone,
    required String password,
    required String passwordConfirmation,
    required String userType,
  }) async {
     return await repository.signUp(
      fName: fName,
      lName: lName,
      phone: phone,
      password: password,
      passwordConfirmation: passwordConfirmation,
      userType: userType,
    );
  }
}
