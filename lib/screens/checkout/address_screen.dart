import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/address_provider.dart';
import '../../models/address.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/empty_state.dart';

class AddressScreen extends StatelessWidget {
  final bool selectMode;
  const AddressScreen({super.key, this.selectMode = false});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AddressProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Delivery Addresses')),
      body: provider.addresses.isEmpty
          ? const EmptyState(icon: Icons.location_off_outlined, title: 'No addresses yet', message: 'Add a delivery address to continue.')
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: provider.addresses.length,
              itemBuilder: (context, index) {
                final address = provider.addresses[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: address.isDefault ? Border.all(color: AppColors.primary) : null,
                  ),
                  child: Row(
                    children: [
                      Icon(address.label == 'Home' ? Icons.home_outlined : Icons.location_on_outlined, color: AppColors.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(address.label, style: const TextStyle(fontWeight: FontWeight.bold)),
                                if (address.isDefault) ...[
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                    decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                                    child: const Text('Default', style: TextStyle(fontSize: 10, color: AppColors.primary)),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(address.fullAddress, style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
                          ],
                        ),
                      ),
                      PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'default') provider.setDefault(address.id);
                          if (value == 'edit') _showAddEditSheet(context, provider, existing: address);
                          if (value == 'delete') provider.deleteAddress(address.id);
                          if (value == 'select' && selectMode) Navigator.pop(context, address);
                        },
                        itemBuilder: (_) => [
                          if (selectMode) const PopupMenuItem(value: 'select', child: Text('Use this address')),
                          const PopupMenuItem(value: 'default', child: Text('Set as default')),
                          const PopupMenuItem(value: 'edit', child: Text('Edit')),
                          const PopupMenuItem(value: 'delete', child: Text('Delete')),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        onPressed: () => _showAddEditSheet(context, provider),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Address', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  void _showAddEditSheet(BuildContext context, AddressProvider provider, {DeliveryAddress? existing}) {
    final labelController = TextEditingController(text: existing?.label ?? 'Home');
    final addressController = TextEditingController(text: existing?.fullAddress ?? '');
    final provinceController = TextEditingController(text: existing?.province ?? '');
    final districtController = TextEditingController(text: existing?.district ?? '');
    final houseController = TextEditingController(text: existing?.houseNumber ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, left: 20, right: 20, top: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(existing == null ? 'Add Address' : 'Edit Address', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              CustomTextField(label: 'Label (Home, Work...)', controller: labelController),
              const SizedBox(height: 12),
              CustomTextField(label: 'House Number', controller: houseController),
              const SizedBox(height: 12),
              CustomTextField(label: 'Province/City', controller: provinceController),
              const SizedBox(height: 12),
              CustomTextField(label: 'District', controller: districtController),
              const SizedBox(height: 12),
              CustomTextField(label: 'Full Address', controller: addressController, maxLines: 2),
              const SizedBox(height: 20),
              CustomButton(
                label: 'Save Address',
                onPressed: () {
                  if (addressController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content: Text('Full address is required')));
                    return;
                  }
                  if (existing == null) {
                    provider.addAddress(DeliveryAddress(
                      id: 'a${DateTime.now().millisecondsSinceEpoch}',
                      label: labelController.text,
                      fullAddress: addressController.text,
                      province: provinceController.text,
                      district: districtController.text,
                      houseNumber: houseController.text,
                    ));
                  } else {
                    provider.editAddress(
                      existing.id,
                      DeliveryAddress(
                        id: existing.id,
                        label: labelController.text,
                        fullAddress: addressController.text,
                        province: provinceController.text,
                        district: districtController.text,
                        houseNumber: houseController.text,
                        isDefault: existing.isDefault,
                      ),
                    );
                  }
                  Navigator.pop(ctx);
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
