import 'package:bakeDelivary/features/my_orders/domain/entities/my_order_delivery_entity.dart';
import 'package:bakeDelivary/features/my_orders/domain/entities/orders_entity.dart';

abstract class MyOrdersRepository {
  Future<OrdersWithPaginationEntity> fetchOrders({required int page, required int limit});
  Future<List<OrderEntityDelivery>> fetchMyOrders();
  Future<void> completeOrder(int orderId);

}
