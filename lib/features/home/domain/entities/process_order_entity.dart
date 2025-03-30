class ProcessOrderEntity {
  final int id;
  final ClientEntity client;
  final AddressEntity address;
  final String status;
  final List<ProductEntityProcess> products;
  final double subtotal;
  final double shipping;
  final double total;
  final String createdAt;
  final String time;

  ProcessOrderEntity({
    required this.id,
    required this.client,
    required this.address,
    required this.status,
    required this.products,
    required this.subtotal,
    required this.shipping,
    required this.total,
    required this.createdAt,
    required this.time,
  });
}

class ClientEntity {
  final int id;
  final String name;
  final String email;
  final String phone;

  ClientEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });
}

class AddressEntity {
  final int id;
  final String fullAddress;
  final StreetEntity street;
  final String buildingNumber;
  final String floor;
  final String apartmentNumber;
  final double lat;
  final double long;
  final int isDefault;

  AddressEntity({
    required this.id,
    required this.fullAddress,
    required this.street,
    required this.buildingNumber,
    required this.floor,
    required this.apartmentNumber,
    required this.lat,
    required this.long,
    required this.isDefault,
  });
}

class StreetEntity {
  final int id;
  final String name;
  final double rate;
  final AreaEntity area;
  final BranchEntity branch;

  StreetEntity({
    required this.id,
    required this.name,
    required this.rate,
    required this.area,
    required this.branch,
  });
}

class AreaEntity {
  final int id;
  final String name;
  final CityEntity city;

  AreaEntity({
    required this.id,
    required this.name,
    required this.city,
  });
}

class CityEntity {
  final int id;
  final String name;

  CityEntity({
    required this.id,
    required this.name,
  });
}

class BranchEntity {
  final int id;
  final String name;

  BranchEntity({
    required this.id,
    required this.name,
  });
}

class ProductEntityProcess {
  final int id;
  final String name;
  final String image;
  final int quantity;
  final double price;
  final double total;

  ProductEntityProcess({
    required this.id,
    required this.name,
    required this.image,
    required this.quantity,
    required this.price,
    required this.total,
  });
}
