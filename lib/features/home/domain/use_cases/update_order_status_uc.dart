import 'package:bakeDelivary/features/home/domain/repositories/product_repository.dart';

class UpdateOrderStatusUseCase {
  final ProductsRepository productsRepository;

  UpdateOrderStatusUseCase({required this.productsRepository});

  Future<void> execute(int orderId) async {
    try {
      // Calling the repository to update the order status
      await productsRepository.updateOrderStatusToShipped(orderId);
    } catch (e) {
      // Handle error appropriately, log if necessary
      throw Exception("Failed to update order status: $e");
    }
  }
}
