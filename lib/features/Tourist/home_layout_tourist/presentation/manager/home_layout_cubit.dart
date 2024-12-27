import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../../first_feature/presentation/screens/feature_screen.dart';

part 'home_layout_state.dart';

class HomeLayoutCubit extends Cubit<HomeLayoutState> {
  int currentIndex = 0;

  HomeLayoutCubit() : super(HomeLayoutInitial());

  // Method to change the current page
  void changePage(int index) {
    currentIndex = index;
    emit(HomeLayoutPageChanged(index));
  }

  // Return the widget corresponding to the current tab
  Widget getCurrentPage() {
    switch (currentIndex) {
      case 0:
        return const HomeScreen();
      case 1:
        return const HomeScreen();
      case 2:
        return const HomeScreen();
      default:
        return const HomeScreen();
    }
  }
}
