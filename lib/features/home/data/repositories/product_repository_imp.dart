import 'dart:developer';

import 'package:bakeDelivary/features/home/data/data_sources/products_remote_data_source.dart';
import 'package:bakeDelivary/features/home/domain/entities/process_order_entity.dart';
import 'package:bakeDelivary/features/home/domain/entities/products_entity.dart';
import 'package:bakeDelivary/features/home/domain/repositories/product_repository.dart';

import '../../domain/entities/all_product_entity.dart';
import '../../domain/entities/branch_entity.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource remoteDataSource;

  ProductsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CategoryWithProductsEntity>> getProducts() async {
    try {
      final models = await remoteDataSource.fetchAllProducts();

      final entities = models.map((e) => e.toEntity()).toList();

      return entities;
    } catch (e, stack) {
      log('[Repository Error] Failed to fetch products: $e\n$stack');
      rethrow;
    }
  }
  @override
  Future<List<OrderDetailsEntity>> fetchProcessingOrders() async {
    try {
      // Fetch the orders from remote data source
      final models = await remoteDataSource.fetchProcessingOrders();

      // Convert the models to entities
      final entities = models.map((e) => e.toEntity()).toList();

      return entities;
    } catch (e, stack) {
      log('[Repository Error] Failed to fetch processing orders: $e\n$stack');
      rethrow;
    }
  }
  @override
  Future<void> updateOrderStatusToShipped(int orderId) async {
    try {
       await remoteDataSource.updateOrderStatusToShipped(orderId);
    } catch (e, stack) {
      log('[Repository Error] Failed to update order status: $e\n$stack');
      rethrow;
    }
  }


  @override
  Future<List<OrderDetailsEntity>> fetchOwnerOrders({
    required int branchId,
    required List<String> status,
  }) async {
    try {
      final models = await remoteDataSource.fetchOwnerOrders(
        branchId: branchId,
        status: status,
      );
      final entities = models.map((e) => e.toEntity()).toList();
      return entities;
    } catch (e, stack) {
      log('[Repository Error] Failed to fetch owner orders: $e\n$stack');
      rethrow;
    }
  }
  @override
  Future<List<BranchOwnerEntity>> fetchOwnerBranches() async {
    try {
      final models = await remoteDataSource.fetchOwnerBranches();
      return models.map((e) => e.toEntity()).toList();
    } catch (e, stack) {
      log('[Repository Error] Failed to fetch owner branches: $e\n$stack');
      rethrow;
    }
  }
  @override
  Future<List<OrderDetailsEntity>> fetchManagerOrders({
    required List<String> status,
  }) async {
    try {
      final models = await remoteDataSource.fetchManagerOrders(status: status);
      return models.map((e) => e.toEntity()).toList();
    } catch (e, stack) {
      log('[Repository Error] Failed to fetch manager orders: $e\n$stack');
      rethrow;
    }
  }
}
