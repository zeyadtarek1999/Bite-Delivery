import '../../domain/entities/my_order_delivery_entity.dart';

class OrderModelDelivery extends OrderEntityDelivery {
  OrderModelDelivery({
    required int id,
    required ClientModel client,
    required DeliveryModel delivery,
    required AddressModel address,
    required String status,
    required List<ProductModel> products,
    required double subtotal,
    required double shipping,
    required double total,
    required String shippedAt,
    required String? completedAt,
    required String createdAt,
    required String time,
  }) : super(
    id: id,
    client: client,
    delivery: delivery,
    address: address,
    status: status,
    products: products,
    subtotal: subtotal,
    shipping: shipping,
    total: total,
    shippedAt: shippedAt,
    completedAt: completedAt,
    createdAt: createdAt,
    time: time,
  );

  factory OrderModelDelivery.fromJson(Map<String, dynamic> json) {
    return OrderModelDelivery(
      id: json['id'],
      client: ClientModel.fromJson(json['client']),
      delivery: DeliveryModel.fromJson(json['delivery']),
      address: AddressModel.fromJson(json['address']),
      status: json['status'],
      products: (json['products'] as List)
          .map((productJson) => ProductModel.fromJson(productJson))
          .toList(),
      subtotal: json['subtotal'].toDouble(),
      shipping: json['shipping'].toDouble(),
      total: json['total'].toDouble(),
      shippedAt: json['shipped_at'],
      completedAt: json['completed_at'],
      createdAt: json['created_at'],
      time: json['time'],
    );
  }

}
extension OrderModelDeliveryExtension on OrderModelDelivery {
  OrderEntityDelivery toEntity() {
    return OrderEntityDelivery(
      id: id,
      client: client,
      delivery: delivery,
      address: address,
      status: status,
      products: products,
      subtotal: subtotal,
      shipping: shipping,
      total: total,
      shippedAt: shippedAt,
      completedAt: completedAt,
      createdAt: createdAt,
      time: time,
    );
  }
}

class ClientModel extends ClientEntity {
  ClientModel({
    required int id,
    required String name,
    required String email,
    required String phone,
  }) : super(id: id, name: name, email: email, phone: phone);

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}

class DeliveryModel extends DeliveryEntity {
  DeliveryModel({
    required int id,
    required BranchModel branch,
    required UserModel user,
  }) : super(id: id, branch: branch, user: user);

  factory DeliveryModel.fromJson(Map<String, dynamic> json) {
    return DeliveryModel(
      id: json['id'],
      branch: BranchModel.fromJson(json['branch']),
      user: UserModel.fromJson(json['user']),
    );
  }
}

class AddressModel extends AddressEntity {
  AddressModel({
    required int id,
    required String fullAddress,
    required StreetModel street,
    required String buildingNumber,
    required String floor,
    required String apartmentNumber,
    required String lat,
    required String long,
    required int isDefault,
  }) : super(
    id: id,
    fullAddress: fullAddress,
    street: street,
    buildingNumber: buildingNumber,
    floor: floor,
    apartmentNumber: apartmentNumber,
    lat: lat,
    long: long,
    isDefault: isDefault,
  );

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'],
      fullAddress: json['full_address'],
      street: StreetModel.fromJson(json['street']),
      buildingNumber: json['building_number'],
      floor: json['floor'],
      apartmentNumber: json['apartment_number'],
      lat: json['lat'],
      long: json['long'],
      isDefault: json['is_default'],
    );
  }
}

class StreetModel extends StreetEntity {
  StreetModel({
    required int id,
    required String name,
    required double rate,
    required AreaModel area,
    required BranchModel branch,
  }) : super(id: id, name: name, rate: rate, area: area, branch: branch);

  factory StreetModel.fromJson(Map<String, dynamic> json) {
    return StreetModel(
      id: json['id'],
      name: json['name'],
      rate: (json['rate'] as num).toDouble(), // <-- هذا هو الحل
      area: AreaModel.fromJson(json['area']),
      branch: BranchModel.fromJson(json['branch']),
    );
  }

}

class AreaModel extends AreaEntity {
  AreaModel({
    required int id,
    required String name,
    required CityModel city,
  }) : super(id: id, name: name, city: city);

  factory AreaModel.fromJson(Map<String, dynamic> json) {
    return AreaModel(
      id: json['id'],
      name: json['name'],
      city: CityModel.fromJson(json['city']),
    );
  }
}

class CityModel extends CityEntity {
  CityModel({
    required int id,
    required String name,
  }) : super(id: id, name: name);

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'],
      name: json['name'],
    );
  }
}

class BranchModel extends BranchEntity {
  BranchModel({
    required int id,
    required String name,
  }) : super(id: id, name: name);

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: json['id'],
      name: json['name'],
    );
  }
}

class UserModel extends UserEntity {
  UserModel({
    required int id,
    required String name,
    required String email,
    required String phone,
  }) : super(id: id, name: name, email: email, phone: phone);

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}

class ProductModel extends ProductEntity {
  ProductModel({
    required int id,
    required String name,
    required String image,
    required int quantity,
    required double price,
    required double total,
  }) : super(id: id, name: name, image: image, quantity: quantity, price: price, total: total);

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      quantity: json['quantity'],
      price: json['price'].toDouble(),
      total: json['total'].toDouble(),
    );
  }
}
