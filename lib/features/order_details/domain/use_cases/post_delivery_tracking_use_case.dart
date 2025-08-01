import '../../data/repositories/order_details_repository.dart';

class PostDeliveryTrackingUseCase {
  final OrderDetailsRepository repository;

  PostDeliveryTrackingUseCase({required this.repository});

  Future<void> call({
    required int orderId,
    required String lat,
    required String long,
  }) async {
    await repository.postDeliveryTracking(
      orderId: orderId,
      lat: lat,
      long: long,
    );
  }
}
