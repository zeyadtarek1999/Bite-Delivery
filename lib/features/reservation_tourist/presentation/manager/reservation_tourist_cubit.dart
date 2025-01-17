import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'reservation_tourist_state.dart';

class ReservationTouristCubit extends Cubit<ReservationTouristState> {
  ReservationTouristCubit() : super(ReservationTouristInitial());

  List<Map<String, dynamic>> reservationsTomorrow = [];
  List<Map<String, dynamic>> upcomingReservations = [];

  void loadReservations() {
    reservationsTomorrow = [
      {
        "cities": ["الدرعية", "شارع التحلية", "البوليفارد"],
        "tripDate": "12/01/2025",
        "deleteConfirmationMessage": "هل تريد حذف هذه الرحلة؟",
        "imageUrl": "https://randomuser.me/api/portraits/men/1.jpg",
        "guideName": "محمد السيد",
      },
    ];

    upcomingReservations = [
      {
        "cities": ["الرياض", "شارع العليا", "النخيل مول"],
        "tripDate": "15/01/2025",
        "deleteConfirmationMessage": "هل تريد حذف هذه الرحلة؟",
        "imageUrl": "https://randomuser.me/api/portraits/men/2.jpg",
        "guideName": "خالد الشمري",
      },
    ];

    emit(ReservationTouristLoaded(
      reservationsTomorrow: reservationsTomorrow,
      upcomingReservations: upcomingReservations,
    ));
  }

  void clearReservations() {
    reservationsTomorrow = [];
    upcomingReservations = [];
    emit(ReservationTouristLoaded(
      reservationsTomorrow: reservationsTomorrow,
      upcomingReservations: upcomingReservations,
    ));
  }
}
