import 'dart:developer';

import 'package:bakeDelivary/features/home/data/data_sources/products_remote_data_source.dart';
import 'package:bakeDelivary/features/home/domain/entities/process_order_entity.dart';
import 'package:bakeDelivary/features/home/domain/entities/products_entity.dart';
import 'package:bakeDelivary/features/home/domain/repositories/product_repository.dart';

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
  Future<List<ProcessOrderEntity>> fetchProcessingOrders() async {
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
}
