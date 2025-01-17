part of 'reservation_tourist_cubit.dart';

@immutable
sealed class ReservationTouristState {}

final class ReservationTouristInitial extends ReservationTouristState {}

final class ReservationTouristLoaded extends ReservationTouristState {
  final List<Map<String, dynamic>> reservationsTomorrow;
  final List<Map<String, dynamic>> upcomingReservations;

  ReservationTouristLoaded({
    required this.reservationsTomorrow,
    required this.upcomingReservations,
  });
}
