import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/features/Tourist/home_layout_tourist/presentation/manager/home_layout_cubit.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:satourz/features/Tourist/offer_screen_tourist/presentation/manager/offers_tourist_cubit.dart';
import 'package:satourz/features/common/notification/presentation/manager/notification_cubit.dart';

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
          BlocProvider<NotificationCubit>(
            create: (context) => getIt<NotificationCubit>()..loadNotifications(),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}
