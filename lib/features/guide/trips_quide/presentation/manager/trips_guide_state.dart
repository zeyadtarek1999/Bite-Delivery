part of 'trips_guide_cubit.dart';

@immutable
abstract class TripsGuideState {}

class TripsGuideInitial extends TripsGuideState {}


final class TripsGuideLoaded extends TripsGuideState {
  final List<Map<String, dynamic>> reservationsTomorrow;
  final List<Map<String, dynamic>> upcomingReservations;

  TripsGuideLoaded({
    required this.reservationsTomorrow,
    required this.upcomingReservations,
  });
}
