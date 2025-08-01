class DeliveryLocationEntity {
  final int orderId;
  final LatLngEntity current;
  final LatLngEntity destination;

  const DeliveryLocationEntity({
    required this.orderId,
    required this.current,
    required this.destination,
  });
}

class LatLngEntity {
  final String lat;
  final String long;

  const LatLngEntity({
    required this.lat,
    required this.long,
  });
}
