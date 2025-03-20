import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:satourz/core/helpers/saudi_cities.dart';
import 'package:satourz/core/services/device_info_service.dart';
import 'package:satourz/core/services/permission_service.dart';
import 'package:satourz/features/Tourist/auth/sign_in/presentation/manager/sign_in_cubit.dart';
import 'package:satourz/features/Tourist/auth/sign_up/data/data_sources/sign_up_remote_data_source.dart';
import 'package:satourz/features/Tourist/auth/sign_up/data/repositories/sign_up_repository_imp.dart';
import 'package:satourz/features/Tourist/auth/sign_up/domain/repositories/sign_up_repository.dart';
import 'package:satourz/features/Tourist/auth/sign_up/domain/use_cases/sign_up_uc.dart';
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

import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:satourz/features/guide/auth/sign_in_guide/presentation/manager/sign_in_cubit_guide.dart';
import 'package:satourz/features/guide/auth/sign_up_guide/presentation/manager/sign_up_guide_cubit.dart';
import 'package:satourz/features/guide/home_layout_guide/presentation/manager/home_layout_guide_cubit.dart';
import 'package:satourz/features/guide/home_screen_guide/presentation/manager/home_guide_cubit.dart';
import 'package:satourz/features/guide/offer_screen_guide/presentation/manager/offers_guide_cubit.dart';
import 'package:satourz/features/guide/trips_quide/presentation/manager/trips_guide_cubit.dart';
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

   getIt.registerLazySingleton (() => SplashScreenCubit(  splashUseCase: getIt()));
  getIt.registerLazySingleton<SignUpTouristCubit>(() => SignUpTouristCubit(signUpUseCase: getIt()));
  getIt.registerLazySingleton<SignInCubit>(() => SignInCubit());
  getIt.registerLazySingleton<HomeLayoutCubit>(() => HomeLayoutCubit());
  getIt.registerLazySingleton<HomeTouristCubit>(() => HomeTouristCubit());
  getIt.registerLazySingleton<OffersTouristCubit>(() => OffersTouristCubit());
  getIt.registerLazySingleton<MakeYourPlanCubit>(() => MakeYourPlanCubit());
  getIt.registerLazySingleton<GuideProfileTouristViewCubit>(() => GuideProfileTouristViewCubit());
  getIt.registerLazySingleton<ReservationTouristCubit>(() => ReservationTouristCubit());
  getIt.registerLazySingleton<NotificationCubit>(() => NotificationCubit());
  getIt.registerLazySingleton<ProfileTouristCubit>(() => ProfileTouristCubit());
  getIt.registerLazySingleton<SignUpGuideCubit>(() => SignUpGuideCubit());
  getIt.registerLazySingleton<HomeLayoutGuideCubit>(() => HomeLayoutGuideCubit());
  getIt.registerLazySingleton<HomeGuideCubit>(() => HomeGuideCubit());
  getIt.registerLazySingleton<SignInGuideCubit>(() => SignInGuideCubit());
  getIt.registerLazySingleton<TripsGuideCubit>(() => TripsGuideCubit());
  getIt.registerLazySingleton<OffersGuideCubit>(() => OffersGuideCubit());

  /// Use cases

getIt
      .registerLazySingleton (() => SplashUseCase(  )); // use get it when implement
getIt
      .registerLazySingleton (() => SignUpUseCase( repository: getIt() ));

  /// Repository
  // getIt.registerLazySingleton<FirstFeatureRepository>(() =>
  //     FirstFeatureRepositoryImpl(networkInfo: getIt(), firstFeatureRemoteDataSource: getIt()));
getIt.registerLazySingleton<SignUpRepository>(() =>
    SignUpRepositoryImpl( remoteDataSource: getIt()));

  /// Data Sources
  // getIt.registerLazySingleton<FirstFeatureRemoteDataSource>(
  //     () => FirstFeatureRemoteDataSourceImpl(client: getIt()));
   
  getIt.registerLazySingleton<SignUpRemoteDataSource>(
     () => SignUpRemoteDataSourceImpl(client: getIt(), cacheHelper: getIt(),deviceService: getIt()));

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
  getIt.registerLazySingleton(() => SaudiCitiesHelper());
  getIt.registerLazySingleton(() => DeviceService());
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
