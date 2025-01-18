import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:satourz/core/services/permission_service.dart';
import 'package:satourz/features/Tourist/auth/sign_in/presentation/manager/sign_in_cubit.dart';
import 'package:satourz/features/Tourist/auth/sign_up/presentation/manager/sign_up_tourist_cubit.dart';
import 'package:satourz/features/Tourist/guide_profile_tourist_view/presentation/manager/guide_profile_tourist_view_cubit.dart';
import 'package:satourz/features/Tourist/home_layout_tourist/presentation/manager/home_layout_cubit.dart';
 import 'package:satourz/features/Tourist/home_screen_tourist/presentation/manager/home_tourist_cubit.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:satourz/features/Tourist/offer_screen_tourist/presentation/manager/offers_tourist_cubit.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/manager/reservation_tourist_cubit.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/manager/profile_tourist_cubit.dart';
import 'package:satourz/features/common/notification/presentation/manager/notification_cubit.dart';

import 'package:satourz/features/common/splash_screen/domain/use_cases/splash_uc.dart';
import 'package:satourz/features/common/splash_screen/presentation/manager/splash_screen_cubit.dart';
import 'package:satourz/features/first_feature/data/data_sources/first_feature_remote_data_source.dart';
import 'package:satourz/features/first_feature/data/repositories/first_feature_repo_impl.dart';
import 'package:satourz/features/first_feature/domain/repositories/first_feature_repo.dart';
import 'package:satourz/features/first_feature/domain/use_cases/first_feature_uc.dart';
import 'package:satourz/features/first_feature/presentation/manager/cat_fact_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
 import 'package:shared_preferences/shared_preferences.dart';
import 'core/api/api_consumer.dart';
import 'core/api/app_interceptors.dart';
import 'core/api/dio_consumer.dart';
import 'core/helpers/shared_prefrences.dart';
import 'core/network/netwok_info.dart';
import 'core/services/alert_service.dart';
import 'core/services/url_launcher_service.dart';

final getIt = GetIt.instance;

Future<void> getItInit() async {
  //! Features

  /// Blocs

  getIt.registerLazySingleton<CatFactCubit>(() => CatFactCubit(featureUc: getIt()));
  getIt.registerLazySingleton (() => SplashScreenCubit(  splashUseCase: getIt()));
  getIt.registerLazySingleton<SignUpTouristCubit>(() => SignUpTouristCubit());
  getIt.registerLazySingleton<SignInCubit>(() => SignInCubit());
  getIt.registerLazySingleton<HomeLayoutCubit>(() => HomeLayoutCubit());
  getIt.registerLazySingleton<HomeTouristCubit>(() => HomeTouristCubit());
  getIt.registerLazySingleton<OffersTouristCubit>(() => OffersTouristCubit());
  getIt.registerLazySingleton<MakeYourPlanCubit>(() => MakeYourPlanCubit());
  getIt.registerLazySingleton<GuideProfileTouristViewCubit>(() => GuideProfileTouristViewCubit());
  getIt.registerLazySingleton<ReservationTouristCubit>(() => ReservationTouristCubit());
  getIt.registerLazySingleton<NotificationCubit>(() => NotificationCubit());
  getIt.registerLazySingleton<ProfileTouristCubit>(() => ProfileTouristCubit());

  /// Use cases

  getIt
      .registerLazySingleton<FirstFeatureUc>(() => FirstFeatureUc(firstFeatureRepository: getIt()));
getIt
      .registerLazySingleton (() => SplashUseCase(  )); // use get it when implement

  /// Repository
  getIt.registerLazySingleton<FirstFeatureRepository>(() =>
      FirstFeatureRepositoryImpl(networkInfo: getIt(), firstFeatureRemoteDataSource: getIt()));

  /// Data Sources
  getIt.registerLazySingleton<FirstFeatureRemoteDataSource>(
      () => FirstFeatureRemoteDataSourceImpl(client: getIt()));

  /// Core
  getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(connectionChecker: getIt()));
  getIt.registerLazySingleton<ApiConsumer>(() => DioConsumer(client: getIt()));

  /// External
  SharedPreferences preferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton(() => preferences);
  getIt.registerLazySingleton(() => AppInterceptors());
  // getIt.registerLazySingleton(() => LogInterceptor(
  //     request: true,
  //     requestBody: true,
  //     requestHeader: true,
  //     responseBody: true,
  //     responseHeader: false,
  //     error: true));
  getIt.registerLazySingleton(() => InternetConnectionChecker());
  getIt.registerLazySingleton(() => CacheHelper());
  getIt.registerLazySingleton(() => UrlLauncherService());
  getIt.registerLazySingleton(() => PermissionService());
  getIt.registerLazySingleton(() => AlertService());
  getIt.registerLazySingleton(() => PrettyDioLogger(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        compact: true,
        maxWidth: 90,
        enabled: kDebugMode,
      ));
  getIt.registerLazySingleton(() => Dio());
}
