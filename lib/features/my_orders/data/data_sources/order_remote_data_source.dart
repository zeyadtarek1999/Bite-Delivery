import 'dart:developer';
import 'package:bakeDelivary/core/api/api_consumer.dart';
import 'package:bakeDelivary/core/api/end_points.dart';
import 'package:bakeDelivary/features/my_orders/data/models/my_order_delivery_model.dart';
import 'package:bakeDelivary/features/my_orders/data/models/orders_model.dart';
import 'package:bakeDelivary/features/my_orders/domain/entities/orders_entity.dart';

import '../../../home/data/models/all_product_model.dart';

abstract class MyOrderRemoteDataSource {
  Future<OrdersWithPaginationModel> fetchOrders(int page, int limit);
  Future<List<OrderDetailsModel>> fetchOrdersDelivery();
  Future<void> completeOrder(int orderId);
}

class MyOrderRemoteDataSourceImpl implements MyOrderRemoteDataSource {
  final ApiConsumer client;

  MyOrderRemoteDataSourceImpl({required this.client});

  @override
  Future<OrdersWithPaginationModel> fetchOrders(int page, int limit) async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.myOrder}?page=$page&limit=$limit',
      );

      log('[API Response] Orders: $response');

      if (response['data'] != null && response['data']['orders'] != null) {
        final orders = response['data']['orders'];
        final pagination = response['data']['pagination'];

        log('[API Orders]: $orders');
        log('[API Pagination]: $pagination');

        return OrdersWithPaginationModel.fromJson(response);
      } else {
        throw Exception('Invalid response structure: Missing data or orders');
      }
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch orders: $error\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<List<OrderDetailsModel>> fetchOrdersDelivery() async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.deliveryMyOrder}',
        queryParameters: {
          'status[]': ['completed'],
        },
      );

      log('[API Response] Orders: $response');

      if (response['data'] != null && response['data']['orders'] != null) {
        final orders = response['data']['orders'];

        final List<OrderDetailsModel> orderModels = (orders as List)
            .map((orderJson) => OrderDetailsModel.fromJson(orderJson))
            .toList();

        return orderModels;
      } else {
        throw Exception('Invalid response structure: Missing data or orders');
      }
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch orders: $error\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<void> completeOrder(int orderId) async {
    try {
      final response = await client.patch(
        '${EndPoints.baseUrl}delivery/orders/$orderId/completed',
      );

      log('[API Response] Order marked as completed: $response');
    } catch (error, stackTrace) {
      log('[API Error] Failed to complete order: $error\n$stackTrace');
      rethrow;
    }
  }
}
