import 'package:bakeDelivary/features/home/domain/entities/all_product_entity.dart';
import 'package:bakeDelivary/features/home/domain/entities/process_order_entity.dart';
import 'package:bakeDelivary/features/home/domain/repositories/product_repository.dart';

class FetchOwnerOrdersUseCase {
  final ProductsRepository repository;

  FetchOwnerOrdersUseCase(this.repository);

  Future<List<OrderDetailsEntity>> call({
    required int branchId,
    required List<String> status,
  }) async {
    return await repository.fetchOwnerOrders(
      branchId: branchId,
      status: status,
    );
  }
}
