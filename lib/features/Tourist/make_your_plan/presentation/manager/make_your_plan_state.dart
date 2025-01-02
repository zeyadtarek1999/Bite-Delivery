part of 'make_your_plan_cubit.dart';

@immutable
sealed class MakeYourPlanState {}

final class MakeYourPlanInitial extends MakeYourPlanState {}

final class MakeYourPlanTabSwitched extends MakeYourPlanState {
  final int tabIndex;

  MakeYourPlanTabSwitched(this.tabIndex);
}
