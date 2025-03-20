import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:satourz/features/Tourist/auth/sign_up/data/data_sources/sign_up_remote_data_source.dart';
 import 'package:satourz/core/error/failures.dart';
import 'package:satourz/features/Tourist/auth/sign_up/domain/entities/sign_up_entity.dart';
import 'package:satourz/features/Tourist/auth/sign_up/domain/repositories/sign_up_repository.dart';

class SignUpRepositoryImpl implements SignUpRepository {
  final SignUpRemoteDataSource remoteDataSource;

  SignUpRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, SignUpEntity>> signUp({
    required String fName,
    required String lName,
    required String phone,
    required String password,
    required String passwordConfirmation,
    required String userType,
  }) async {
    try {
      final result = await remoteDataSource.signUp(
        fName: fName,
        lName: lName,
        phone: phone,
        password: password,
        passwordConfirmation: passwordConfirmation,
        userType: userType,
      );

      return result.fold(
            (failure) => Left(failure),
            (signUpModel) {
           final signUpEntity = SignUpEntity(
            msg: signUpModel.msg,
            data: signUpModel.data,
          );
          return Right(signUpEntity);
        },
      );
    } catch (e) {
      log('Error in repository: $e');
      return Left(ServerFailure(e.toString()));
    }
  }
}
