import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:satourz/features/Tourist/home_screen_tourist/presentation/pages/home_screen_tourist.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/pages/make_your_plan_screen.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/pages/reservation_tourist_screen.dart';

import '../../../../first_feature/presentation/screens/feature_screen.dart';

part 'home_layout_state.dart';

class HomeLayoutCubit extends Cubit<HomeLayoutState> {
  int currentIndex = 0;

  HomeLayoutCubit() : super(HomeLayoutInitial());

  void changePage(int index) {
    currentIndex = index;
    emit(HomeLayoutPageChanged(index));
  }

  Widget getCurrentPage() {
    switch (currentIndex) {
      case 0:
        return const HomeTouristScreen();
      case 1:
        return const MakeYourPlanScreen();
      case 2:
        return const ReservationTouristScreen();
      default:
        return const HomeScreen();
    }
  }
}
