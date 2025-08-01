import 'package:bakeDelivary/features/home/domain/entities/process_order_entity.dart';
import 'package:bakeDelivary/features/home/domain/repositories/product_repository.dart';

import '../entities/all_product_entity.dart';

class FetchProcessingOrdersUseCase {
  final ProductsRepository repository;

  FetchProcessingOrdersUseCase(this.repository);

  Future<List<OrderDetailsEntity>> call() async {
    return await repository.fetchProcessingOrders();
  }
}
