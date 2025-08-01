
import '../../data/repositories/order_details_repository.dart';
import '../entities/delivery_location_entity.dart';

class GetDeliveryTrackingUseCase {
  final OrderDetailsRepository repository;

  GetDeliveryTrackingUseCase({required this.repository});

  Future<DeliveryLocationEntity> call(int orderId) async {
    return await repository.getDeliveryTracking(orderId);
  }
}
