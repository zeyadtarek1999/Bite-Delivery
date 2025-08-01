import '../../domain/entities/branch_entity.dart';

class BranchOwnerModel extends BranchOwnerEntity {
  BranchOwnerModel({
    required int id,
    required String name,
  }) : super(id: id, name: name);

  factory BranchOwnerModel.fromJson(Map<String, dynamic> json) {
    return BranchOwnerModel(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  BranchOwnerEntity toEntity() {
    return BranchOwnerEntity(
      id: id,
      name: name,
    );
  }
}
