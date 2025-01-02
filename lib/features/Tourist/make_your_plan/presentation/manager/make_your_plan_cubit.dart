import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'make_your_plan_state.dart';

class MakeYourPlanCubit extends Cubit<MakeYourPlanState> {
  MakeYourPlanCubit() : super(MakeYourPlanInitial());

  void switchTab(int index) {
    emit(MakeYourPlanTabSwitched(index));
  }
}
