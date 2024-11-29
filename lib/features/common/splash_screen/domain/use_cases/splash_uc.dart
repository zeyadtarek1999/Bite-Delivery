// splash_use_case.dart
import 'package:dartz/dartz.dart';
import 'package:satourz/core/error/failures.dart';

class SplashUseCase {
  Future<Either<Failure, bool>> execute() async {
    try {
       bool isAuthenticated = true;

       return Right(isAuthenticated);
    } catch (e) {

      return Left(CacheFailure('Failed to load user data'));
    }
  }
}
