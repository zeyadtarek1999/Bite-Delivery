
import 'package:bakeDelivary/features/home/domain/entities/process_order_entity.dart';
import 'package:bakeDelivary/features/home/domain/entities/products_entity.dart';

abstract class ProductsRepository {
  Future<List<CategoryWithProductsEntity>> getProducts();
  Future<List<ProcessOrderEntity>> fetchProcessingOrders();
  Future<void> updateOrderStatusToShipped(int orderId);

}
