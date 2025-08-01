class OrderDetailsEntity {
  final int? id;
  final String? status;
  final ClientEntity? client;
  final DeliveryEntity? delivery;
  final AddressEntity? address;
  final List<AllProductEntity>? products;
  final double? subtotal;
  final double? shipping;
  final double? total;
  final String? shippedAt;
  final String? completedAt;
  final String? createdAt;
  final String? time;

  OrderDetailsEntity({
    this.id,
    this.status,
    this.client,
    this.delivery,
    this.address,
    this.products,
    this.subtotal,
    this.shipping,
    this.total,
    this.shippedAt,
    this.completedAt,
    this.createdAt,
    this.time,
  });
}

class ClientEntity {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;

  ClientEntity({
    this.id,
    this.name,
    this.email,
    this.phone,
  });

  ClientEntity toEntity() => this;
}

class DeliveryEntity {
  final int? id;
  final BranchEntity? branch;
  final UserEntity? user;

  DeliveryEntity({
    this.id,
    this.branch,
    this.user,
  });

  DeliveryEntity toEntity() => this;
}

class AddressEntity {
  final int? id;
  final String? fullAddress;
  final String? buildingNumber;
  final String? floor;
  final String? apartmentNumber;
  final String? lat;
  final String? long;
  final int? isDefault;
  final StreetEntity? street;

  AddressEntity({
    this.id,
    this.fullAddress,
    this.buildingNumber,
    this.floor,
    this.apartmentNumber,
    this.lat,
    this.long,
    this.isDefault,
    this.street,
  });

  AddressEntity toEntity() => this;
}

class StreetEntity {
  final int? id;
  final String? name;
  final int? rate;
  final AreaEntity? area;
  final BranchEntity? branch;

  StreetEntity({
    this.id,
    this.name,
    this.rate,
    this.area,
    this.branch,
  });

  StreetEntity toEntity() => this;
}

class AreaEntity {
  final int? id;
  final String? name;
  final CityEntity? city;

  AreaEntity({
    this.id,
    this.name,
    this.city,
  });

  AreaEntity toEntity() => this;
}

class CityEntity {
  final int? id;
  final String? name;

  CityEntity({
    this.id,
    this.name,
  });

  CityEntity toEntity() => this;
}

class BranchEntity {
  final int? id;
  final String? name;

  BranchEntity({
    this.id,
    this.name,
  });

  BranchEntity toEntity() => this;
}

class UserEntity {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;

  UserEntity({
    this.id,
    this.name,
    this.email,
    this.phone,
  });

  UserEntity toEntity() => this;
}

class AllProductEntity {
  final int? id;
  final String? name;
  final String? image;
  final int? quantity;
  final double? price;
  final double? total;

  AllProductEntity({
    this.id,
    this.name,
    this.image,
    this.quantity,
    this.price,
    this.total,
  });

  AllProductEntity toEntity() => this;
}
