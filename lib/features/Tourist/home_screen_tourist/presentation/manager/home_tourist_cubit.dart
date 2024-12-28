import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'home_tourist_state.dart';

class HomeTouristCubit extends Cubit<HomeTouristState> {
  HomeTouristCubit() : super(HomeTouristInitial());
}
