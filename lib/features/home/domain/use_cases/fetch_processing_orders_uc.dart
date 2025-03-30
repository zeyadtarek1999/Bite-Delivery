import 'package:bakeDelivary/features/home/domain/entities/process_order_entity.dart';
import 'package:bakeDelivary/features/home/domain/repositories/product_repository.dart';

class FetchProcessingOrdersUseCase {
  final ProductsRepository repository;

  FetchProcessingOrdersUseCase(this.repository);

  Future<List<ProcessOrderEntity>> call() async {
    return await repository.fetchProcessingOrders();
  }
}
