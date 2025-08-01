
import 'package:bakeDelivary/features/home/domain/entities/process_order_entity.dart';
import 'package:bakeDelivary/features/home/domain/entities/products_entity.dart';

import '../entities/all_product_entity.dart';
import '../entities/branch_entity.dart';

abstract class ProductsRepository {
  Future<List<CategoryWithProductsEntity>> getProducts();
  Future<List<OrderDetailsEntity>> fetchProcessingOrders();
  Future<void> updateOrderStatusToShipped(int orderId);
  Future<List<OrderDetailsEntity>> fetchOwnerOrders({
    required int branchId,
    required List<String> status,
  });
  Future<List<BranchOwnerEntity>> fetchOwnerBranches();
  Future<List<OrderDetailsEntity>> fetchManagerOrders({
    required List<String> status,
  });
}
