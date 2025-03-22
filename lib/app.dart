import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:connectivity_wrapper/connectivity_wrapper.dart';
import 'package:satourz/config/themes/app_theme.dart';
import 'package:satourz/core/utils/text_direction.dart';
import 'config/routes/app_routes.dart';
import 'shared_widgets/no_internet_screen/no_internet_screen.dart';
import 'dart:ui' as ui;

///     global navigator key
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ConnectivityAppWrapper(
      app: Directionality(
        textDirection: ui.TextDirection.ltr,
        child: ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          splitScreenMode: false,
          builder: (_, child) {
            return ConnectivityWidgetWrapper(
              offlineWidget: const NoInternetScreen(),
              child: MaterialApp(
                navigatorKey: navigatorKey,
                debugShowCheckedModeBanner: false,
                title: 'satourz',
                theme: appTheme(),
                initialRoute: AppRoutes.splashScreenRoute,
                routes: AppRoutes.routes,
                localizationsDelegates: context.localizationDelegates,
                supportedLocales: context.supportedLocales,
                locale: context.locale,
                builder: (context, child) {
                  return Directionality(
                    textDirection: getTextDirection(context),
                    child: child!,
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
