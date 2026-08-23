import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/address_provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/notification_provider.dart';
import '../../models/address.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import 'address_screen.dart';
import '../order/order_confirmation_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _paymentMethod = 'Cash on Delivery';
  final _noteController = TextEditingController();
  bool _placing = false;

  final _paymentOptions = const ['Cash on Delivery', 'ABA QR Payment', 'ACLEDA QR Payment'];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final addressProvider = context.watch<AddressProvider>();
    final defaultAddress = addressProvider.defaultAddress;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle('Delivery Address'),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: defaultAddress == null
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('No address selected', style: TextStyle(color: AppColors.danger)),
                      TextButton(
                        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddressScreen())),
                        child: const Text('Add'),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      const Icon(Icons.location_on, color: AppColors.primary),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(defaultAddress.label, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text(defaultAddress.fullAddress, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          final selected = await Navigator.of(context).push<DeliveryAddress>(
                            MaterialPageRoute(builder: (_) => const AddressScreen(selectMode: true)),
                          );
                          if (selected != null) {
                            context.read<AddressProvider>().setDefault(selected.id);
                          }
                        },
                        child: const Text('Change'),
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: 20),
          _sectionTitle('Payment Method'),
          Container(
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: _paymentOptions.map((option) {
                return RadioListTile<String>(
                  value: option,
                  groupValue: _paymentMethod,
                  onChanged: (v) => setState(() => _paymentMethod = v ?? _paymentMethod),
                  title: Text(option),
                  activeColor: AppColors.primary,
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 20),
          _sectionTitle('Order Note'),
          Container(
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(
              controller: _noteController,
              maxLines: 2,
              decoration: const InputDecoration(border: InputBorder.none, hintText: 'Add a note for the delivery driver...'),
            ),
          ),
          const SizedBox(height: 20),
          _sectionTitle('Order Summary'),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                _row('Subtotal', cart.subtotal),
                _row('Delivery Fee', cart.deliveryFee),
                if (cart.couponDiscount > 0) _row('Discount', -cart.couponDiscount, color: AppColors.success),
                const Divider(),
                _row('Total', cart.grandTotal, bold: true),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomButton(
            label: 'Confirm Order · \$${cart.grandTotal.toStringAsFixed(2)}',
            loading: _placing,
            onPressed: () async {
              if (cart.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Your cart is empty')));
                return;
              }
              if (defaultAddress == null) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please add a delivery address')));
                return;
              }
              setState(() => _placing = true);
              await Future.delayed(const Duration(milliseconds: 800));
              final order = context.read<OrderProvider>().placeOrder(
                    items: cart.items,
                    restaurantId: cart.restaurantId!,
                    subtotal: cart.subtotal,
                    deliveryFee: cart.deliveryFee,
                    discount: cart.couponDiscount,
                    total: cart.grandTotal,
                    paymentMethod: _paymentMethod,
                    deliveryAddress: defaultAddress,
                    note: _noteController.text.isEmpty ? null : _noteController.text,
                  );
              context.read<NotificationProvider>().addNotification(
                    title: 'Order Confirmed',
                    message: 'Your order ${order.id} has been placed successfully.',
                  );
              cart.clearCart();
              setState(() => _placing = false);
              if (!mounted) return;
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => OrderConfirmationScreen(orderId: order.id)),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
      );

  Widget _row(String label, double value, {bool bold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
          Text('${value < 0 ? '-' : ''}\$${value.abs().toStringAsFixed(2)}',
              style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal, color: color)),
        ],
      ),
    );
  }
}
