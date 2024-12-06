
import 'package:satourz/features/Tourist/auth/sign_up/presentation/pages/sign_up_add_phone_tourist.dart';
import 'package:satourz/features/Tourist/auth/sign_up/presentation/pages/sign_up_screen_tourist.dart';
import 'package:satourz/features/common/on_boarding/presentation/pages/on_boarding_screen.dart';
import 'package:satourz/features/common/splash_screen/presentation/pages/splash_screen.dart';
import 'package:satourz/features/common/welcome_screen/presentation/pages/welcome_screen.dart';

import '../../features/first_feature/presentation/screens/feature_screen.dart';

class AppRoutes {

  /// CommonRoutes
  static String homeScreenRoute = 'homeScreen';
  static String splashScreenRoute = 'splashScreen';
  static String onBoardingScreenRoute = 'onBoardingScreen';
  static String welcomeScreenRoute = 'welcomeScreen';

  /// TouristRoutes
  static String signUpScreenTouristRoute = 'signUpScreenTourist';
  static String signUpAddPhoneTouristRoute = 'signUpAddPhoneTourist';




  /// GuideRoutes

  static get routes {
    return {
      /// CommonRoutes

      AppRoutes.homeScreenRoute: (context) => const HomeScreen(),
      AppRoutes.splashScreenRoute: (context) => const SplashScreen(),
      AppRoutes.onBoardingScreenRoute: (context) => const OnBoardingScreen(),
      AppRoutes.welcomeScreenRoute: (context) => const WelcomeScreen(),



      /// TouristRoutes

      AppRoutes.signUpScreenTouristRoute: (context) => const SignUpScreenTourist(),
      AppRoutes.signUpAddPhoneTouristRoute: (context) => const SignUpAddPhoneTourist(),





    };
  }
}
