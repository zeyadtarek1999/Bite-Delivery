import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'reservation_tourist_state.dart';

class ReservationTouristCubit extends Cubit<ReservationTouristState> {
  ReservationTouristCubit() : super(ReservationTouristInitial());
}
