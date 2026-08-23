import 'package:flutter/material.dart';
import '../models/address.dart';

class AddressProvider extends ChangeNotifier {
  final List<DeliveryAddress> _addresses = [
    DeliveryAddress(
      id: 'a1',
      label: 'Home',
      fullAddress: 'House 12, St. 271, Sangkat Tuol Tumpung, Phnom Penh',
      province: 'Phnom Penh',
      district: 'Chamkar Mon',
      commune: 'Tuol Tumpung',
      street: '271',
      houseNumber: '12',
      isDefault: true,
    ),
  ];

  List<DeliveryAddress> get addresses => List.unmodifiable(_addresses);

  DeliveryAddress? get defaultAddress {
    if (_addresses.isEmpty) return null;
    return _addresses.firstWhere(
      (a) => a.isDefault,
      orElse: () => _addresses.first,
    );
  }

  void addAddress(DeliveryAddress address) {
    if (_addresses.isEmpty) address.isDefault = true;
    _addresses.add(address);
    notifyListeners();
  }

  void editAddress(String id, DeliveryAddress updated) {
    final index = _addresses.indexWhere((a) => a.id == id);
    if (index >= 0) {
      _addresses[index] = updated;
      notifyListeners();
    }
  }

  void deleteAddress(String id) {
    _addresses.removeWhere((a) => a.id == id);
    if (_addresses.isNotEmpty && !_addresses.any((a) => a.isDefault)) {
      _addresses.first.isDefault = true;
    }
    notifyListeners();
  }

  void setDefault(String id) {
    for (final a in _addresses) {
      a.isDefault = a.id == id;
    }
    notifyListeners();
  }
}
