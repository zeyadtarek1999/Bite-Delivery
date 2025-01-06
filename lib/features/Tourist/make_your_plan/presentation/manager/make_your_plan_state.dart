part of 'make_your_plan_cubit.dart';

@immutable
sealed class MakeYourPlanState {}

final class MakeYourPlanInitial extends MakeYourPlanState {}

final class MakeYourPlanTabSwitched extends MakeYourPlanState {
  final int tabIndex;

  MakeYourPlanTabSwitched(this.tabIndex);
}

class MakeYourPlanDateUpdated extends MakeYourPlanState {
  final DateTime selectedDate;

  MakeYourPlanDateUpdated(this.selectedDate);
}

class MakeYourPlanTimeUpdated extends MakeYourPlanState {
  final TimeOfDay selectedTime;

  MakeYourPlanTimeUpdated(this.selectedTime);
}

class MakeYourPlanAmPmToggled extends MakeYourPlanState {
  final bool isAm;

  MakeYourPlanAmPmToggled(this.isAm);
}
class MakeYourPlanAdultsUpdated extends MakeYourPlanState {
  final int adultsCount;

  MakeYourPlanAdultsUpdated(this.adultsCount);
}

class MakeYourPlanChildrenUpdated extends MakeYourPlanState {
  final int childrenCount;

  MakeYourPlanChildrenUpdated(this.childrenCount);
}
class MakeYourPlanDestinationsFiltered extends MakeYourPlanState {
  final List<String> filteredDestinations;

  MakeYourPlanDestinationsFiltered(this.filteredDestinations);
}

class MakeYourPlanDestinationToggled extends MakeYourPlanState {
  final List<String> selectedDestinations;

  MakeYourPlanDestinationToggled(this.selectedDestinations);
}

class MakeYourPlanSliderUpdated extends MakeYourPlanState {
  final double sliderValue;

  MakeYourPlanSliderUpdated(this.sliderValue);
}class MakeYourPlanSheetDestinationToggled extends MakeYourPlanState {
  final String selectedCity;

  MakeYourPlanSheetDestinationToggled(this.selectedCity);
}