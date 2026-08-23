import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/empty_state.dart';
import '../checkout/checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _couponController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        actions: [
          if (!cart.isEmpty)
            TextButton(
              onPressed: () => cart.clearCart(),
              child: const Text('Clear', style: TextStyle(color: AppColors.danger)),
            ),
        ],
      ),
      body: cart.isEmpty
          ? const EmptyState(icon: Icons.shopping_cart_outlined, title: 'Your cart is empty', message: 'Browse restaurants and add some delicious food!')
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...cart.items.map((item) => Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(item.food.image, width: 64, height: 64, fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(width: 64, height: 64, color: Colors.grey.shade200)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.food.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                                const SizedBox(height: 4),
                                Text('\$${item.food.finalPrice.toStringAsFixed(2)}', style: const TextStyle(color: AppColors.primary)),
                                if (item.note != null && item.note!.isNotEmpty)
                                  Text('Note: ${item.note}', style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () => context.read<CartProvider>().decreaseQuantity(item.food.id),
                                    child: const Icon(Icons.remove_circle_outline, size: 22),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                    child: Text('${item.quantity}'),
                                  ),
                                  InkWell(
                                    onTap: () => context.read<CartProvider>().increaseQuantity(item.food.id),
                                    child: const Icon(Icons.add_circle_outline, size: 22, color: AppColors.primary),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _couponController,
                          decoration: const InputDecoration(
                            hintText: 'Enter coupon code',
                            border: InputBorder.none,
                            prefixIcon: Icon(Icons.local_offer_outlined),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          final error = context.read<CartProvider>().applyCoupon(_couponController.text);
                          if (error != null) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coupon applied!')));
                          }
                        },
                        child: const Text('Apply'),
                      ),
                    ],
                  ),
                ),
                if (cart.appliedCoupon != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Chip(
                      label: Text('${cart.appliedCoupon!.code} applied'),
                      onDeleted: () => context.read<CartProvider>().removeCoupon(),
                      backgroundColor: AppColors.success.withOpacity(0.1),
                    ),
                  ),
                const SizedBox(height: 16),
                _summaryRow('Subtotal', cart.subtotal),
                _summaryRow('Delivery Fee', cart.deliveryFee),
                if (cart.couponDiscount > 0) _summaryRow('Discount', -cart.couponDiscount, color: AppColors.success),
                const Divider(),
                _summaryRow('Grand Total', cart.grandTotal, bold: true),
              ],
            ),
      bottomNavigationBar: cart.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: CustomButton(
                  label: 'Proceed to Checkout',
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CheckoutScreen())),
                ),
              ),
            ),
    );
  }

  Widget _summaryRow(String label, double value, {bool bold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal, fontSize: bold ? 16 : 14)),
          Text(
            '${value < 0 ? '-' : ''}\$${value.abs().toStringAsFixed(2)}',
            style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal, fontSize: bold ? 16 : 14, color: color),
          ),
        ],
      ),
    );
  }
}
