import 'package:bakeDelivary/features/my_orders/domain/repositories/orders_repository.dart';

class CompleteOrderUseCase {
  final MyOrdersRepository repository;

  CompleteOrderUseCase({required this.repository});

  Future<void> execute(int orderId) async {
    return await repository.completeOrder(orderId);
  }
}
