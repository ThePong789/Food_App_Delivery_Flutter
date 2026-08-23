import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/order_provider.dart';
import '../../models/order.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import 'order_tracking_screen.dart';

class OrderDetailScreen extends StatelessWidget {
  final String orderId;
  const OrderDetailScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrderProvider>().getById(orderId);
    if (order == null) {
      return const Scaffold(body: Center(child: Text('Order not found')));
    }

    return Scaffold(
      appBar: AppBar(title: Text('Order ${order.id}')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(order.restaurantLogo, width: 50, height: 50, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(width: 50, height: 50, color: Colors.grey.shade200)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(order.restaurantName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('${order.orderDate}'.substring(0, 16), style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Text(order.status.label, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
          ),
          const SizedBox(height: 20),
          const Text('Items', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 10),
          ...order.items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(item.image, width: 44, height: 44, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(width: 44, height: 44, color: Colors.grey.shade200)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text('${item.foodName} x${item.quantity}')),
                    Text('\$${item.subtotal.toStringAsFixed(2)}'),
                  ],
                ),
              )),
          const Divider(height: 24),
          _row('Subtotal', order.subtotal),
          _row('Delivery Fee', order.deliveryFee),
          if (order.discount > 0) _row('Discount', -order.discount, color: AppColors.success),
          const Divider(),
          _row('Total', order.total, bold: true),
          const SizedBox(height: 20),
          const Text('Delivery Address', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 8),
          Text('${order.deliveryAddress.label} · ${order.deliveryAddress.fullAddress}', style: const TextStyle(color: AppColors.textGrey)),
          const SizedBox(height: 12),
          const Text('Payment Method', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 8),
          Text(order.paymentMethod, style: const TextStyle(color: AppColors.textGrey)),
          if (order.note != null) ...[
            const SizedBox(height: 12),
            const Text('Note', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 8),
            Text(order.note!, style: const TextStyle(color: AppColors.textGrey)),
          ],
          const SizedBox(height: 24),
          if (order.status != OrderStatus.delivered && order.status != OrderStatus.cancelled)
            CustomButton(
              label: 'Track Order',
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => OrderTrackingScreen(orderId: order.id))),
            ),
          if (order.status == OrderStatus.pending) ...[
            const SizedBox(height: 12),
            CustomButton(
              label: 'Cancel Order',
              outlined: true,
              onPressed: () => context.read<OrderProvider>().cancelOrder(order.id),
            ),
          ],
        ],
      ),
    );
  }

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
