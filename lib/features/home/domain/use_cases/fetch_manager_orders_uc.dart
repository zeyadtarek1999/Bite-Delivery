import 'package:bakeDelivary/features/home/domain/entities/all_product_entity.dart';
import 'package:bakeDelivary/features/home/domain/repositories/product_repository.dart';

class FetchManagerOrdersUseCase {
  final ProductsRepository repository;

  FetchManagerOrdersUseCase(this.repository);

  Future<List<OrderDetailsEntity>> call({
    required List<String> status,
  }) async {
    return await repository.fetchManagerOrders(status: status);
  }
}
