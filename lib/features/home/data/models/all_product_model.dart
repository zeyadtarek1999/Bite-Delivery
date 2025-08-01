import '../../domain/entities/all_product_entity.dart';

class OrderDetailsModel extends OrderDetailsEntity {
  OrderDetailsModel({
    int? id,
    String? status,
    ClientModel? client,
    DeliveryModel? delivery,
    AddressModel? address,
    List<AllProductModel>? products,
    double? subtotal,
    double? shipping,
    double? total,
    String? shippedAt,
    String? completedAt,
    String? createdAt,
    String? time,
  }) : super(
    id: id,
    status: status,
    client: client,
    delivery: delivery,
    address: address,
    products: products,
    subtotal: subtotal,
    shipping: shipping,
    total: total,
    shippedAt: shippedAt,
    completedAt: completedAt,
    createdAt: createdAt,
    time: time,
  );

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailsModel(
      id: json['id'],
      status: json['status'],
      client: json['client'] != null ? ClientModel.fromJson(json['client']) : null,
      delivery: json['delivery'] != null ? DeliveryModel.fromJson(json['delivery']) : null,
      address: json['address'] != null ? AddressModel.fromJson(json['address']) : null,
      products: (json['products'] as List?)?.map((e) => AllProductModel.fromJson(e)).toList(),
      subtotal: (json['subtotal'] as num?)?.toDouble(),
      shipping: (json['shipping'] as num?)?.toDouble(),
      total: (json['total'] as num?)?.toDouble(),
      shippedAt: json['shipped_at'],
      completedAt: json['completed_at'],
      createdAt: json['created_at'],
      time: json['time'],
    );
  }

  OrderDetailsEntity toEntity() => OrderDetailsEntity(
    id: id,
    status: status,
    client: client?.toEntity(),
    delivery: delivery?.toEntity(),
    address: address?.toEntity(),
    products: products?.map((e) => e.toEntity()).toList(),
    subtotal: subtotal,
    shipping: shipping,
    total: total,
    shippedAt: shippedAt,
    completedAt: completedAt,
    createdAt: createdAt,
    time: time,
  );
}

class ClientModel extends ClientEntity {
  ClientModel({int? id, String? name, String? email, String? phone})
      : super(id: id, name: name, email: email, phone: phone);

  factory ClientModel.fromJson(Map<String, dynamic> json) => ClientModel(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    phone: json['phone'],
  );

  ClientEntity toEntity() => ClientEntity(id: id, name: name, email: email, phone: phone);
}

class DeliveryModel extends DeliveryEntity {
  DeliveryModel({int? id, BranchModel? branch, UserModel? user})
      : super(id: id, branch: branch, user: user);

  factory DeliveryModel.fromJson(Map<String, dynamic> json) => DeliveryModel(
    id: json['id'],
    branch: json['branch'] != null ? BranchModel.fromJson(json['branch']) : null,
    user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
  );

  DeliveryEntity toEntity() => DeliveryEntity(
    id: id,
    branch: branch?.toEntity(),
    user: user?.toEntity(),
  );
}

class AddressModel extends AddressEntity {
  AddressModel({
    int? id,
    String? fullAddress,
    String? buildingNumber,
    String? floor,
    String? apartmentNumber,
    String? lat,
    String? long,
    int? isDefault,
    StreetModel? street,
  }) : super(
    id: id,
    fullAddress: fullAddress,
    buildingNumber: buildingNumber,
    floor: floor,
    apartmentNumber: apartmentNumber,
    lat: lat,
    long: long,
    isDefault: isDefault,
    street: street,
  );

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
    id: json['id'],
    fullAddress: json['full_address'],
    buildingNumber: json['building_number'],
    floor: json['floor'],
    apartmentNumber: json['apartment_number'],
    lat: json['lat'],
    long: json['long'],
    isDefault: json['is_default'],
    street: json['street'] != null ? StreetModel.fromJson(json['street']) : null,
  );

  AddressEntity toEntity() => AddressEntity(
    id: id,
    fullAddress: fullAddress,
    buildingNumber: buildingNumber,
    floor: floor,
    apartmentNumber: apartmentNumber,
    lat: lat,
    long: long,
    isDefault: isDefault,
    street: street?.toEntity(),
  );
}

class StreetModel extends StreetEntity {
  StreetModel({int? id, String? name, int? rate, AreaModel? area, BranchModel? branch})
      : super(id: id, name: name, rate: rate, area: area, branch: branch);

  factory StreetModel.fromJson(Map<String, dynamic> json) => StreetModel(
    id: json['id'],
    name: json['name'],
    rate: json['rate'],
    area: json['area'] != null ? AreaModel.fromJson(json['area']) : null,
    branch: json['branch'] != null ? BranchModel.fromJson(json['branch']) : null,
  );

  StreetEntity toEntity() => StreetEntity(
    id: id,
    name: name,
    rate: rate,
    area: area?.toEntity(),
    branch: branch?.toEntity(),
  );
}

class AreaModel extends AreaEntity {
  AreaModel({int? id, String? name, CityModel? city})
      : super(id: id, name: name, city: city);

  factory AreaModel.fromJson(Map<String, dynamic> json) => AreaModel(
    id: json['id'],
    name: json['name'],
    city: json['city'] != null ? CityModel.fromJson(json['city']) : null,
  );

  AreaEntity toEntity() => AreaEntity(id: id, name: name, city: city?.toEntity());
}

class CityModel extends CityEntity {
  CityModel({int? id, String? name}) : super(id: id, name: name);

  factory CityModel.fromJson(Map<String, dynamic> json) => CityModel(
    id: json['id'],
    name: json['name'],
  );

  CityEntity toEntity() => CityEntity(id: id, name: name);
}

class BranchModel extends BranchEntity {
  BranchModel({int? id, String? name}) : super(id: id, name: name);

  factory BranchModel.fromJson(Map<String, dynamic> json) => BranchModel(
    id: json['id'],
    name: json['name'],
  );

  BranchEntity toEntity() => BranchEntity(id: id, name: name);
}

class UserModel extends UserEntity {
  UserModel({int? id, String? name, String? email, String? phone})
      : super(id: id, name: name, email: email, phone: phone);

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    phone: json['phone'],
  );

  UserEntity toEntity() => UserEntity(id: id, name: name, email: email, phone: phone);
}

class AllProductModel extends AllProductEntity {
  AllProductModel({int? id, String? name, String? image, int? quantity, double? price, double? total})
      : super(id: id, name: name, image: image, quantity: quantity, price: price, total: total);

  factory AllProductModel.fromJson(Map<String, dynamic> json) => AllProductModel(
    id: json['id'] as int?,
    name: json['name'] as String?,
    image: json['image'] as String?,
    quantity: json['quantity'] as int?,
    price: (json['price'] as num?)?.toDouble(),
    total: (json['total'] as num?)?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'image': image,
    'quantity': quantity,
    'price': price,
    'total': total,
  };

  AllProductEntity toEntity() => AllProductEntity(
    id: id,
    name: name,
    image: image,
    quantity: quantity,
    price: price,
    total: total,
  );
}
