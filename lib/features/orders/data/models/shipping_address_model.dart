import '../../domain/entites/shipping_address_entity.dart';

class ShippingAddressModel {
  String? name;
  String? address;
  String? city;
  String? floor;
  String? email;
  String? phone;

  ShippingAddressModel(
      {this.name, this.address, this.city, this.floor, this.email, this.phone});

  factory ShippingAddressModel.fromJson(Map<String, dynamic> json) =>
      ShippingAddressModel(
        name: json['name'],
        address: json['address'],
        city: json['city'],
        floor: json['floor'],
        email: json['email'],
        phone: json['phone'],
      );
  @override
  String toString() {
    return '$address $city $floor';
  }

  toJson() => {
        'name': name,
        'address': address,
        'city': city,
        'floor': floor,
        'email': email,
        'phone': phone,
      };

  toEntity() => ShippingAddressEntity(
        name: name,
        address: address,
        city: city,
        floor: floor,
        email: email,
        phone: phone,
      );
}
