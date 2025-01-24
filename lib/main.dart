import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/features/Tourist/home_layout_tourist/presentation/manager/home_layout_cubit.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:satourz/features/Tourist/offer_screen_tourist/presentation/manager/offers_tourist_cubit.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/manager/profile_tourist_cubit.dart';
import 'package:satourz/features/common/notification/presentation/manager/notification_cubit.dart';
import 'package:satourz/features/guide/auth/sign_up_guide/presentation/manager/sign_up_guide_cubit.dart';
import 'package:satourz/features/guide/home_layout_guide/presentation/manager/home_layout_guide_cubit.dart';
import 'package:satourz/features/guide/home_screen_guide/presentation/manager/home_guide_cubit.dart';
import 'package:satourz/features/guide/offer_screen_guide/presentation/manager/offers_guide_cubit.dart';
import 'package:satourz/features/guide/trips_quide/presentation/manager/trips_guide_cubit.dart';

import 'app.dart';
import 'core/observers/bloc_observer.dart';
import 'injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  Bloc.observer = MyBlocObserver();
  EasyLocalization.ensureInitialized();
  await getItInit();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/languages',
      fallbackLocale: const Locale('en'),
      child: MultiBlocProvider(
        providers: [
          BlocProvider<OffersTouristCubit>(
            create: (context) => getIt<OffersTouristCubit>(),
          ),
          BlocProvider<MakeYourPlanCubit>(
            create: (context) => getIt<MakeYourPlanCubit>(),
          ),
          BlocProvider<HomeLayoutCubit>(
            create: (context) => getIt<HomeLayoutCubit>(),
          ),
          BlocProvider<HomeLayoutGuideCubit>(
            create: (context) => getIt<HomeLayoutGuideCubit>(),
          ),
          BlocProvider<NotificationCubit>(
            create: (context) =>
                getIt<NotificationCubit>()..loadNotifications(),
          ),
          BlocProvider<SignUpGuideCubit>(
            create: (_) => getIt<SignUpGuideCubit>(),
          ),
          BlocProvider<HomeGuideCubit>(
            create: (_) => getIt<HomeGuideCubit>(),
          ),
          BlocProvider<OffersGuideCubit>(
            create: (_) => getIt<OffersGuideCubit>(),
          ),
          BlocProvider<TripsGuideCubit>(
            create: (_) => getIt<TripsGuideCubit>(),
          ),
          BlocProvider<ProfileTouristCubit>(
            create: (_) => getIt<ProfileTouristCubit>(),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}
