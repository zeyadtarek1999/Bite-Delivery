import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'make_your_plan_state.dart';

class MakeYourPlanCubit extends Cubit<MakeYourPlanState> {
  MakeYourPlanCubit() : super(MakeYourPlanInitial()) {
    filteredDestinations = List.from(allDestinations);
  }

  void switchTab(int index) {
    emit(MakeYourPlanTabSwitched(index));
  }

  TimeOfDay selectedTime = TimeOfDay.now();
  bool isAm = true;
  DateTime? selectedDate;

  int adultsCount = 0;
  int childrenCount = 0;
  final TextEditingController recommendationController =
      TextEditingController();
  final ScrollController recommendationControllerScroll =
  ScrollController();
  List<String> allDestinations = [
    'الدرعية التاريخية',
    'البوليفارد رياض سيتي',
    'شارع التحلية',
    'حديقة الملك عبدالله',
    'حديقة الوطن',
    'منتزه سلام',
    'حي الطريف في الدرعية',
    'متحف المصمك',
    'الرياض بارك مول',
    'قلعة الأخدود',
    'قصر الإمارة التاريخي',
    'منتزه الحاجب - عنيزة',
    'سوق المسوكف الشعبي',
    'قلعة عيرف',
    'جبال أجا وسلمى',
  ];

  List<String> filteredDestinations = [];
  List<String> selectedDestinations = [];

  double sliderValue = 0;

  void pickDate(DateTime? date) {
    if (date != null) {
      selectedDate = date;
      emit(MakeYourPlanDateUpdated(selectedDate!));
    }
  }

  void pickTime(TimeOfDay time) {
    selectedTime = time;
    emit(MakeYourPlanTimeUpdated(selectedTime));
  }

  void toggleAmPm() {
    isAm = !isAm;
    emit(MakeYourPlanAmPmToggled(isAm));
  }

  void setAmPm(bool isAmSelected) {
    isAm = isAmSelected;
    emit(MakeYourPlanAmPmToggled(isAm));
  }

  void incrementAdults() {
    adultsCount++;
    emit(MakeYourPlanAdultsUpdated(adultsCount));
  }

  void decrementAdults() {
    if (adultsCount > 0) {
      adultsCount--;
      emit(MakeYourPlanAdultsUpdated(adultsCount));
    }
  }

  void updateAdultsCount(int count) {
    adultsCount = count;
    emit(MakeYourPlanAdultsUpdated(adultsCount));
  }

  void updateChildrenCount(int count) {
    childrenCount = count;
    emit(MakeYourPlanChildrenUpdated(childrenCount));
  }

  void searchDestination(String query) {
    filteredDestinations = allDestinations
        .where((destination) => destination.contains(query))
        .toList();
    emit(MakeYourPlanDestinationsFiltered(filteredDestinations));
  }

  void toggleDestination(String destination) {
    if (selectedDestinations.contains(destination)) {
      selectedDestinations.remove(destination);
    } else {
      selectedDestinations.add(destination);
    }
    emit(MakeYourPlanDestinationToggled(selectedDestinations));
  }
  String? selectedCity;
  void toggleSheetDestination(String destination) {
    selectedCity = destination;
    emit(MakeYourPlanSheetDestinationToggled(destination));
  }
  void updateSliderValue(double value) {
    sliderValue = value;
    emit(MakeYourPlanSliderUpdated(sliderValue));
  }
}
