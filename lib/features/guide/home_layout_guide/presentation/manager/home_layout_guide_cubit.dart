import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:satourz/features/Tourist/home_screen_tourist/presentation/pages/home_screen_tourist.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/pages/make_your_plan_screen.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/pages/reservation_tourist_screen.dart';
import 'package:satourz/features/guide/home_screen_guide/presentation/pages/guide_home_screen.dart';
import 'package:satourz/features/guide/offer_screen_guide/presentation/pages/offers_guide_screen.dart';
import 'package:satourz/features/guide/trips_quide/presentation/pages/trips_guides_screens.dart';


part 'home_layout_guide_state.dart';

class HomeLayoutGuideCubit extends Cubit<HomeLayoutGuideState> {
  int currentIndex = 0;

  HomeLayoutGuideCubit() : super(HomeLayoutGuideInitial());

  void changePage(int index) {
    currentIndex = index;
    emit(HomeLayoutGuidePageChanged(index));
  }

  Widget getCurrentPage() {
    switch (currentIndex) {
      case 0:
        return const GuideHomeScreen();
      case 1:
        return const OffersScreenGuide();
      case 2:
        return const TripsGuidesScreens();
      default:
        return const HomeTouristScreen();
    }
  }
}
