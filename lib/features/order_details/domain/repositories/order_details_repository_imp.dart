import '../../data/data_sources/order_details_remote_data_source.dart';
import '../../data/repositories/order_details_repository.dart';
import '../../domain/entities/delivery_location_entity.dart';

class OrderDetailsRepositoryImpl implements OrderDetailsRepository {
  final OrderDetailsRemoteDataSource remoteDataSource;

  OrderDetailsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<DeliveryLocationEntity> getDeliveryTracking(int orderId) async {
    final model = await remoteDataSource.getDeliveryTracking(orderId);
    return model;
  }

  @override
  Future<void> postDeliveryTracking({
    required int orderId,
    required String lat,
    required String long,
  }) async {
    await remoteDataSource.postDeliveryTracking(
      orderId: orderId,
      lat: lat,
      long: long,
    );
  }
}
