import 'package:bakeDelivary/features/addresses/presentation/pages/add_address_screen.dart';
import 'package:bakeDelivary/features/addresses/presentation/pages/address_map_screen.dart';
import 'package:bakeDelivary/features/addresses/presentation/pages/addresses_screen.dart';
import 'package:bakeDelivary/features/auth/forget_password/presentation/pages/change_pass_screen.dart';
import 'package:bakeDelivary/features/auth/forget_password/presentation/pages/forget_pass_screen.dart';
import 'package:bakeDelivary/features/auth/register/presentation/pages/register_screen.dart';
import 'package:bakeDelivary/features/auth/sign_in/presentation/pages/sign_in_choose_type.dart';
import 'package:bakeDelivary/features/auth/sign_in/presentation/pages/sign_in_screen.dart';
import 'package:bakeDelivary/features/cart/presentation/pages/cart_screen.dart';
import 'package:bakeDelivary/features/home/presentation/pages/order_details_delivary.dart';
import 'package:bakeDelivary/features/home_layout/presentation/pages/home_layout.dart';
import 'package:bakeDelivary/features/my_orders/presentation/pages/my_order_details_screen.dart';
import 'package:bakeDelivary/features/my_orders/presentation/pages/my_order_screen.dart';
import 'package:bakeDelivary/features/on_boarding/presentation/pages/on_boarding_screen.dart';

import 'package:bakeDelivary/features/first_feature/presentation/screens/feature_screen.dart';
import 'package:bakeDelivary/features/order_details/presentation/pages/order_details_screen.dart';
import 'package:bakeDelivary/features/profile/presentation/pages/profile_page_screen.dart';
import 'package:bakeDelivary/features/profile/presentation/pages/terms_and_conditions.dart';

class AppRoutes {
  static String homeScreenRoute = 'homeScreen';
  static String onBoardingScreen = 'onBoardingScreen';
  static String registerScreen = 'registerScreen';
  static String signInScreen = 'signInScreen';
  static String forgetPassScreen = 'forgetPassScreen';
  static String changePassScreen = 'changePassScreen';
  static String homeLayout = 'homeLayout';
  static String cartScreen = 'cartScreen';
  static String orderDetailsScreen = 'orderDetailsScreen';
  static String myOrdersScreen = 'myOrdersScreen';
  static String addressScreen = 'addressScreen';
  static String addAddressScreen = 'addAddressScreen';
  static String addressMapScreen = 'addressMapScreen';
  static String editProfileScreen = 'editProfileScreen';
  static String termsAndConditionsScreen = 'termsAndConditionsScreen';
  static String signInTypeScreen = 'signInTypeScreen';
  static String orderDetailsDelivary = 'orderDetailsDelivary';
  static String myOrderDetailsDeliveryScreen = 'myOrderDetailsDeliveryScreen';

  static get routes {
    return {
      AppRoutes.homeScreenRoute: (context) => const HomeScreen(),
      AppRoutes.onBoardingScreen: (context) =>   OnBoardingScreen(),
      AppRoutes.registerScreen: (context) =>   RegisterScreen(),
      // AppRoutes.signInScreen: (context) =>   SignInScreen(),
      AppRoutes.forgetPassScreen: (context) =>   ForgetPassScreen(),
      AppRoutes.changePassScreen: (context) =>   ChangePassScreen(),
      AppRoutes.homeLayout: (context) =>   HomeLayout(),
      AppRoutes.cartScreen: (context) =>   CartScreen(),
      AppRoutes.orderDetailsScreen: (context) =>   OrderDetailsScreen(),
      AppRoutes.myOrdersScreen: (context) =>   MyOrdersScreen(),
      AppRoutes.addressScreen: (context) =>   AddressScreen(),
      AppRoutes.addAddressScreen: (context) =>   AddAddressScreen(),
      AppRoutes.addressMapScreen: (context) =>   AddressMapScreen(),
      AppRoutes.editProfileScreen: (context) =>   EditProfileScreen(),
      AppRoutes.termsAndConditionsScreen: (context) =>   TermsAndConditionsScreen(),
      AppRoutes.signInTypeScreen: (context) =>   SignInTypeScreen(),
      AppRoutes.orderDetailsDelivary: (context) =>   OrderDetailsDelivary(),
      AppRoutes.myOrderDetailsDeliveryScreen: (context) =>   MyOrderDetailsDeliveryScreen(),
    };
  }
}
