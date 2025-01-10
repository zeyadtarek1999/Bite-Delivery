import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'guide_profile_tourist_view_state.dart';

class GuideProfileTouristViewCubit extends Cubit<GuideProfileTouristViewState> {
  GuideProfileTouristViewCubit() : super(GuideProfileTouristViewInitial());
}
