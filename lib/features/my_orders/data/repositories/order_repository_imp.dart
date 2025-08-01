import 'dart:developer';
import 'package:bakeDelivary/features/my_orders/data/data_sources/order_remote_data_source.dart';
import 'package:bakeDelivary/features/my_orders/data/models/my_order_delivery_model.dart';
import 'package:bakeDelivary/features/my_orders/domain/entities/my_order_delivery_entity.dart';
import 'package:bakeDelivary/features/my_orders/domain/entities/orders_entity.dart'; // Use entities
import 'package:bakeDelivary/features/my_orders/domain/repositories/orders_repository.dart';

import '../../../home/data/models/all_product_model.dart';
import '../../../home/domain/entities/all_product_entity.dart';

class MyOrdersRepositoryImpl implements MyOrdersRepository {
  final MyOrderRemoteDataSource remoteDataSource;

  MyOrdersRepositoryImpl({required this.remoteDataSource});

  @override
  Future<OrdersWithPaginationEntity> fetchOrders({required int page, required int limit}) async {
    try {
       final ordersWithPagination = await remoteDataSource.fetchOrders(page, limit);
      return ordersWithPagination; // Return the OrdersWithPaginationEntity

    } catch (e, stackTrace) {
      log('[Repository Error] Failed to fetch orders: $e\n$stackTrace');
      rethrow; // Rethrow the error to handle it later in the service
    }
  }
  @override
  Future<List<OrderDetailsEntity>> fetchMyOrders() async {
    try {
      // Fetch the orders from the remote data source
      final OrderDetailsModel = await remoteDataSource.fetchOrdersDelivery();

      // Convert the models to domain entities
      final orderEntities = OrderDetailsModel.map((orderModel) => orderModel.toEntity()).toList();

      return orderEntities;
    } catch (e, stackTrace) {
      log('[Repository Error] Failed to fetch orders: $e\n$stackTrace');
      rethrow; // Rethrow the error to handle it later in the service
    }
  }


  @override
  Future<void> completeOrder(int orderId) async {
    try {
      await remoteDataSource.completeOrder(orderId);
    } catch (e, stackTrace) {
      log('[Repository Error] Failed to complete order: $e\n$stackTrace');
      rethrow;
    }
  }
}
