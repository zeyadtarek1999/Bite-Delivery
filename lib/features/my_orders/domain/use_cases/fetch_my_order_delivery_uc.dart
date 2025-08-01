import 'package:bakeDelivary/features/my_orders/domain/entities/my_order_delivery_entity.dart';
import 'package:bakeDelivary/features/my_orders/domain/repositories/orders_repository.dart';

import '../../../home/domain/entities/all_product_entity.dart';

class FetchMyDeliveryOrdersUseCase {
  final MyOrdersRepository repository;

  FetchMyDeliveryOrdersUseCase({required this.repository});

  Future<List<OrderDetailsEntity>> execute() async {
    return await repository.fetchMyOrders();
  }
}
