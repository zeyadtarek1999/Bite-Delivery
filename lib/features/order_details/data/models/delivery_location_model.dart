
import '../../domain/entities/delivery_location_entity.dart';

class DeliveryLocationModel extends DeliveryLocationEntity {
  const DeliveryLocationModel({
    required int orderId,
    required LatLngModel current,
    required LatLngModel destination,
  }) : super(orderId: orderId, current: current, destination: destination);

  factory DeliveryLocationModel.fromJson(Map<String, dynamic> json) {
    return DeliveryLocationModel(
      orderId: json['order_id'],
      current: LatLngModel.fromJson(json['current']),
      destination: LatLngModel.fromJson(json['destination']),
    );
  }

  Map<String, dynamic> toJson() => {
    'order_id': orderId,
    'current': (current as LatLngModel).toJson(),
    'destination': (destination as LatLngModel).toJson(),
  };
}

class LatLngModel extends LatLngEntity {
  const LatLngModel({
    required String lat,
    required String long,
  }) : super(lat: lat, long: long);

  factory LatLngModel.fromJson(Map<String, dynamic> json) {
    return LatLngModel(
      lat: json['lat'],
      long: json['long'],
    );
  }

  Map<String, dynamic> toJson() => {
    'lat': lat,
    'long': long,
  };
}
