import 'dart:developer';
import '../../../../core/api/api_consumer.dart';
import '../../../../core/api/end_points.dart';
import '../models/delivery_location_model.dart';

abstract class OrderDetailsRemoteDataSource {
  Future<DeliveryLocationModel> getDeliveryTracking(int orderId);

  Future<void> postDeliveryTracking({
    required int orderId,
    required String lat,
    required String long,
  });
}

class OrderDetailsRemoteDataSourceImpl implements OrderDetailsRemoteDataSource {
  final ApiConsumer client;

  OrderDetailsRemoteDataSourceImpl({required this.client});

  @override
  Future<DeliveryLocationModel> getDeliveryTracking(int orderId) async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.deliveryTracking(orderId)}',
      );

      log('[API] Get Delivery Tracking Response: $response');

      return DeliveryLocationModel.fromJson(response['data']);
    } catch (e, stackTrace) {
      log('[OrderDetailsRemoteDataSource] Error: $e\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<void> postDeliveryTracking({
    required int orderId,
    required String lat,
    required String long,
  }) async {
    try {
      final body = {
        'order_id': orderId,
        'lat': lat,
        'long': long,
      };

      final response = await client.post(
        '${EndPoints.baseUrl}${EndPoints.postDeliveryTracking(orderId)}',
        body: body,
      );

      log('[API] Post Delivery Tracking Response: $response');
    } catch (e, stackTrace) {
      log('[OrderDetailsRemoteDataSource] POST Error: $e\n$stackTrace');
      rethrow;
    }
  }
}
