import 'dart:developer';

import 'package:bakeDelivary/core/api/api_consumer.dart';
import 'package:bakeDelivary/core/api/end_points.dart';
import 'package:bakeDelivary/features/home/data/models/process_order_model.dart';
import 'package:bakeDelivary/features/home/data/models/product_model.dart';

import '../models/all_product_model.dart';
import '../models/branch_model.dart';

abstract class ProductsRemoteDataSource {
  Future<List<CategoryWithProductsModel>> fetchAllProducts();
  Future<List<OrderDetailsModel>> fetchProcessingOrders();
  Future<void> updateOrderStatusToShipped(int orderId);

  Future<List<OrderDetailsModel>> fetchOwnerOrders({
    required int branchId,
    required List<String> status,
  });
  Future<List<BranchOwnerModel>> fetchOwnerBranches();
  Future<List<OrderDetailsModel>> fetchManagerOrders({
    required List<String> status,
  });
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
          .map((categoryJson) =>
          CategoryWithProductsModel.fromJson(categoryJson))
          .toList();

      return productsList;
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch products: $error\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<List<OrderDetailsModel>> fetchProcessingOrders() async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.processingOrder}',
      );

      log('[API Response] Processing Orders: $response');

      final List<dynamic> dataList = response['data']['orders'];

      final ordersList = dataList
          .map((orderJson) => OrderDetailsModel.fromJson(orderJson))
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

  @override
  Future<List<OrderDetailsModel>> fetchOwnerOrders({
    required int branchId,
    required List<String> status,
  }) async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.ownerOrders}',
        queryParameters: {
          'branch_id': branchId,
          'status[]': status,
        },
      );


      log('[API Response] Owner Orders: $response');

      final List<dynamic> dataList = response['data']['orders'];

      final ordersList = dataList
          .map((orderJson) => OrderDetailsModel.fromJson(orderJson))
          .toList();

      return ordersList;
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch owner orders: $error\n$stackTrace');
      rethrow;
    }
  }


  @override
  Future<List<BranchOwnerModel>> fetchOwnerBranches() async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.ownerBranches}',
      );

      log('[API Response] Owner Branches: $response');

      final List<dynamic> dataList = response['data']['branches'];

      final branches = dataList
          .map((branchJson) => BranchOwnerModel.fromJson(branchJson))
          .toList();

      return branches;
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch owner branches: $error\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<List<OrderDetailsModel>> fetchManagerOrders({
    required List<String> status,
  }) async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.managerOrders}',
        queryParameters: {
          'status[]': status,
        },
      );

      log('[API Response] Manager Orders: $response');

      final List<dynamic> dataList = response['data']['orders'];

      final ordersList = dataList
          .map((orderJson) => OrderDetailsModel.fromJson(orderJson))
          .toList();

      return ordersList;
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch manager orders: $error\n$stackTrace');
      rethrow;
    }
  }
}