import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:satourz/core/api/api_consumer.dart';
import 'package:satourz/core/api/end_points.dart';
import 'package:satourz/core/app_constants/local_cache_keys.dart';
import 'package:satourz/core/error/failures.dart';
import 'package:satourz/core/services/device_info_service.dart';
import 'package:satourz/features/Tourist/auth/sign_up/data/models/sign_up_model.dart';

import '../../../../../../core/helpers/shared_prefrences.dart';


abstract class SignUpRemoteDataSource {
  Future<Either<Failure, SignUpModel>> signUp({
    required String fName,
    required String lName,
    required String phone,
    required String password,
    required String passwordConfirmation,
    required String userType,
  });
}

class SignUpRemoteDataSourceImpl implements SignUpRemoteDataSource {
  final ApiConsumer client;
  final CacheHelper cacheHelper;
  final DeviceService deviceService;

  SignUpRemoteDataSourceImpl({
    required this.client,
    required this.cacheHelper,
    required this.deviceService,
  })  ;

  @override
  Future<Either<Failure, SignUpModel>> signUp({
    required String fName,
    required String lName,
    required String phone,
    required String password,
    required String passwordConfirmation,
    required String userType,
  }) async {
    try {
       // final deviceId = await deviceService.getDeviceId() ?? 'Unknown';

      final response = await client.post(
        EndPoints.touristRegister,
        body: {
          'f_name': fName,
          'l_name': lName,
          'phone': phone,
          'password': password,
          'password_confirmation': passwordConfirmation,
          'user_type': userType,
          'device_id': 'sdsw',
        },
      );

      final signUpResponse = SignUpModel.fromJson(response);

       final token = signUpResponse.data.user.token;
      final userId = signUpResponse.data.user.userId;
      await cacheHelper.saveData(key: AppLocalCacheKey.token, val: token);
      await cacheHelper.saveData(key: AppLocalCacheKey.userId, val: userId);

      return Right(signUpResponse);
    } catch (error) {
      log('Error in signUp: $error');
      return Left(ServerFailure(error.toString()));
    }
  }
}
