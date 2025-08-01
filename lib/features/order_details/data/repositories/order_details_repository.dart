import '../../domain/entities/delivery_location_entity.dart';

abstract class OrderDetailsRepository {
  Future<DeliveryLocationEntity> getDeliveryTracking(int orderId);

  Future<void> postDeliveryTracking({
    required int orderId,
    required String lat,
    required String long,
  });
}
