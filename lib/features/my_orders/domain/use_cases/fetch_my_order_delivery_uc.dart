import 'package:bakeDelivary/features/my_orders/domain/entities/my_order_delivery_entity.dart';
import 'package:bakeDelivary/features/my_orders/domain/repositories/orders_repository.dart';

class FetchMyDeliveryOrdersUseCase {
  final MyOrdersRepository repository;

  FetchMyDeliveryOrdersUseCase({required this.repository});

  Future<List<OrderEntityDelivery>> execute() async {
    return await repository.fetchMyOrders();
  }
}
