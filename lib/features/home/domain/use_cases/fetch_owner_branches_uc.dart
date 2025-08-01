import 'package:bakeDelivary/features/home/domain/entities/branch_entity.dart';
import 'package:bakeDelivary/features/home/domain/repositories/product_repository.dart';

class FetchOwnerBranchesUseCase {
  final ProductsRepository repository;

  FetchOwnerBranchesUseCase(this.repository);

  Future<List<BranchOwnerEntity>> call() async {
    return await repository.fetchOwnerBranches();
  }
}
