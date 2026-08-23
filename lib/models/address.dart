class DeliveryAddress {
  final String id;
  String label;
  String fullAddress;
  String province;
  String district;
  String commune;
  String street;
  String houseNumber;
  double? latitude;
  double? longitude;
  bool isDefault;

  DeliveryAddress({
    required this.id,
    required this.label,
    required this.fullAddress,
    this.province = '',
    this.district = '',
    this.commune = '',
    this.street = '',
    this.houseNumber = '',
    this.latitude,
    this.longitude,
    this.isDefault = false,
  });
}
