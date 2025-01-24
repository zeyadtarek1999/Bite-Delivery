
import 'package:satourz/features/Tourist/auth/sign_in/presentation/pages/sign_in_screen_tourist.dart';
import 'package:satourz/features/Tourist/auth/sign_up/presentation/pages/sign_up_add_phone_tourist.dart';
import 'package:satourz/features/Tourist/auth/sign_up/presentation/pages/sign_up_screen_tourist.dart';
import 'package:satourz/features/Tourist/guide_profile_tourist_view/presentation/pages/all_reviews_tourist_screen.dart';
import 'package:satourz/features/Tourist/guide_profile_tourist_view/presentation/pages/guide_profile_tourist_view_screen.dart';
import 'package:satourz/features/Tourist/home_layout_tourist/presentation/pages/home_layout_tourist_screen.dart';
 import 'package:satourz/features/Tourist/home_screen_tourist/presentation/pages/home_screen_tourist.dart';
import 'package:satourz/features/Tourist/home_screen_tourist/presentation/pages/search_screen.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/pages/make_your_plan_screen.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/pages/trip_details_screen.dart';
import 'package:satourz/features/Tourist/offer_screen_tourist/presentation/pages/offer_details_screen.dart';
import 'package:satourz/features/Tourist/offer_screen_tourist/presentation/pages/offers_screen.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/pages/reservation_details_tourist_screen.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/pages/reservation_tourist_screen.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/pages/edit_profile_tourist_screen.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/pages/profile_tourist_screen.dart';
import 'package:satourz/features/common/notification/presentation/pages/notification_screen.dart';
import 'package:satourz/features/common/on_boarding/presentation/pages/on_boarding_screen.dart';
import 'package:satourz/features/common/splash_screen/presentation/pages/splash_screen.dart';
import 'package:satourz/features/common/welcome_screen/presentation/pages/welcome_screen.dart';
import 'package:satourz/features/guide/auth/sign_in_guide/presentation/pages/sign_in_screen_guide.dart';
import 'package:satourz/features/guide/auth/sign_up_guide/presentation/pages/sign_up_add_phone_guide.dart';
import 'package:satourz/features/guide/auth/sign_up_guide/presentation/pages/sign_up_check_phone_otp_screen_guide.dart';
import 'package:satourz/features/guide/auth/sign_up_guide/presentation/pages/sign_up_files_guide.dart';
import 'package:satourz/features/guide/auth/sign_up_guide/presentation/pages/sign_up_screen_guide.dart';
import 'package:satourz/features/guide/home_layout_guide/presentation/pages/home_layout_guide_screen.dart';
import 'package:satourz/features/guide/home_screen_guide/presentation/pages/tour_details.dart';
import 'package:satourz/features/guide/trips_quide/presentation/pages/trip_details_guide_screen.dart';
import 'package:satourz/features/guide/trips_quide/presentation/pages/trips_guides_screens.dart';
  import 'package:satourz/shared_widgets/success_screen/success_screen_tourist.dart';

import '../../features/Tourist/auth/sign_up/presentation/pages/sign_up_check_phone_otp_screen.dart';

class AppRoutes {

  /// CommonRoutes
   static String splashScreenRoute = 'splashScreen';
  static String onBoardingScreenRoute = 'onBoardingScreen';
  static String welcomeScreenRoute = 'welcomeScreen';
  static String successScreen = 'successScreen';
  static String notificationScreen = 'notificationScreen';

  /// TouristRoutes
  static String signUpScreenTouristRoute = 'signUpScreenTourist';
  static String signUpAddPhoneTouristRoute = 'signUpAddPhoneTourist';
  static String signUpCheckPhoneOtpScreen = 'signUpCheckPhoneOtpScreen';
  static String signInScreenTourist = 'signInScreenTourist';
  static String homeLayoutTourist = 'homeLayoutTourist';
  static String homeTouristScreen = 'homeTouristScreen';
  static String offersScreenTourist = 'offersScreenTourist';
  static String offerDetailsScreen = 'offerDetailsScreen';
  static String searchScreenTourist = 'searchScreenTourist';
  static String makeYourPlanScreen = 'makeYourPlanScreen';
  static String tripDetailsScreen = 'tripDetailsScreen';
  static String guideProfileScreen = 'guideProfileScreen';
  static String allReviewsTouristScreen = 'allReviewsTouristScreen';
  static String reservationTouristScreen = 'reservationTouristScreen';
  static String reservationDetailsTouristScreen = 'reservationDetailsTouristScreen';
  static String touristProfileScreen = 'touristProfileScreen';
  static String editProfileScreen = 'editProfileScreen';




  /// GuideRoutes
  static String signUpScreenGuide = 'signUpScreenGuide';
  static String signUpFilesGuide = 'signUpFilesGuide';
  static String signUpAddPhoneGuide = 'signUpAddPhoneGuide';
  static String signUpCheckPhoneOtpGuideScreen = 'signUpCheckPhoneOtpGuideScreen';
  static String homeLayoutGuideScreen = 'homeLayoutGuideScreen';
  static String signInScreenGuide = 'signInScreenGuide';
  static String tourDetailsGuide = 'tourDetailsGuide';
  static String tripsGuidesScreens = 'tripsGuidesScreens';
  static String tripDetailsGuideScreen = 'tripDetailsGuideScreen';





  static get routes {
    return {
      /// CommonRoutes

      AppRoutes.splashScreenRoute: (context) => const SplashScreen(),
      AppRoutes.onBoardingScreenRoute: (context) => const OnBoardingScreen(),
      AppRoutes.welcomeScreenRoute: (context) => const WelcomeScreen(),
      AppRoutes.successScreen: (context) => const SuccessScreenTourist(),
      AppRoutes.notificationScreen: (context) => const NotificationScreen(),



      /// TouristRoutes

      AppRoutes.signUpScreenTouristRoute: (context) => const SignUpScreenTourist(),
      AppRoutes.signUpAddPhoneTouristRoute: (context) => const SignUpAddPhoneTourist(),
      AppRoutes.signUpCheckPhoneOtpScreen: (context) => const SignUpCheckPhoneOtpScreen(),
      AppRoutes.signInScreenTourist: (context) => const SignInScreenTourist(),
      AppRoutes.homeLayoutTourist: (context) => const HomeLayoutTourist(),
      AppRoutes.homeTouristScreen: (context) => const HomeTouristScreen(),
      AppRoutes.offersScreenTourist: (context) => const OffersScreenTourist(),
      AppRoutes.offerDetailsScreen: (context) => const OfferDetailsScreen(),
      AppRoutes.searchScreenTourist: (context) => const SearchScreenTourist(),
      AppRoutes.makeYourPlanScreen: (context) => const MakeYourPlanScreen(),
      AppRoutes.tripDetailsScreen: (context) => const TripDetailsScreen(),
      AppRoutes.guideProfileScreen: (context) => const GuideProfileScreen(),
      AppRoutes.allReviewsTouristScreen: (context) => const AllReviewsTouristScreen(),
      AppRoutes.reservationTouristScreen: (context) => const ReservationTouristScreen(),
      AppRoutes.reservationDetailsTouristScreen: (context) => const ReservationDetailsTouristScreen(),
      AppRoutes.touristProfileScreen: (context) => const TouristProfileScreen(),
      AppRoutes.editProfileScreen: (context) => const EditProfileScreen(),


      /// GuideRoutes
      AppRoutes.signUpScreenGuide: (context) => const SignUpScreenGuide(),
       AppRoutes.signUpCheckPhoneOtpGuideScreen: (context) => const SignUpCheckPhoneOtpGuideScreen(),
      AppRoutes.signUpFilesGuide: (context) => const SignUpFilesGuide(),
      AppRoutes.signUpAddPhoneGuide: (context) => const SignUpAddPhoneGuide(),
      AppRoutes.homeLayoutGuideScreen: (context) => const HomeLayoutGuideScreen(),
      AppRoutes.signInScreenGuide: (context) => const SignInScreenGuide(),
      AppRoutes.tourDetailsGuide: (context) => const TourDetailsGuide(),
      AppRoutes.tripsGuidesScreens: (context) => const TripsGuidesScreens(),
      AppRoutes.tripDetailsGuideScreen: (context) => const TripDetailsGuideScreen(),




    };
  }
}
