import 'dart:developer';

import 'package:bakeDelivary/core/api/api_consumer.dart';
import 'package:bakeDelivary/core/api/end_points.dart';
import 'package:bakeDelivary/features/home/data/models/process_order_model.dart';
import 'package:bakeDelivary/features/home/data/models/product_model.dart';

abstract class ProductsRemoteDataSource {
  Future<List<CategoryWithProductsModel>> fetchAllProducts();
  Future<List<ProcessOrderModel>> fetchProcessingOrders();
  Future<void> updateOrderStatusToShipped(int orderId);


}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final ApiConsumer client;

  ProductsRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CategoryWithProductsModel>> fetchAllProducts() async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.products}',
      );

      log('[API Response] Products: $response');

      final List<dynamic> dataList = response['data'];

      final productsList = dataList
          .map((categoryJson) => CategoryWithProductsModel.fromJson(categoryJson))
          .toList();

      return productsList;
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch products: $error\n$stackTrace');
      rethrow;
    }
  }
  @override
  Future<List<ProcessOrderModel>> fetchProcessingOrders() async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.processingOrder}',
      );

      log('[API Response] Processing Orders: $response');

      final List<dynamic> dataList = response['data']['orders'];

      final ordersList = dataList
          .map((orderJson) => ProcessOrderModel.fromJson(orderJson))
          .toList();

      return ordersList;
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch processing orders: $error\n$stackTrace');
      rethrow;
    }
  }
  @override
  Future<void> updateOrderStatusToShipped(int orderId) async {
    try {
      final response = await client.patch(
        '${EndPoints.baseUrl}delivery/orders/$orderId/shipped',
      );

      log('[API Response] Order updated to shipped: $response');
    } catch (error, stackTrace) {
      log('[API Error] Failed to update order status: $error\n$stackTrace');
      rethrow;
    }
  }
}
