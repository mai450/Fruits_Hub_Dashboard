class ShippingAddressEntity {
  String? name;
  String? address;
  String? city;
  String? floor;
  String? email;
  String? phone;

  ShippingAddressEntity(
      {this.name, this.address, this.city, this.floor, this.email, this.phone});

  @override
  String toString() {
    return '$address $city $floor';
  }
}
