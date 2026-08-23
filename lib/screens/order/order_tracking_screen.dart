import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/order_provider.dart';
import '../../models/order.dart';
import '../../utils/constants.dart';
import '../../widgets/order_status_stepper.dart';
import '../../widgets/custom_button.dart';

class OrderTrackingScreen extends StatelessWidget {
  final String orderId;
  const OrderTrackingScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<OrderProvider>();
    final order = orderProvider.getById(orderId);

    if (order == null) {
      return const Scaffold(body: Center(child: Text('Order not found')));
    }

    final canAdvance = order.status != OrderStatus.delivered && order.status != OrderStatus.cancelled;

    return Scaffold(
      appBar: AppBar(title: Text('Track Order · ${order.id}')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(14)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(order.status.label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary)),
                const SizedBox(height: 4),
                const Text('Demo tracking — driver location is simulated for study purposes.', style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          if (order.status == OrderStatus.onDelivery)
            Container(
              height: 160,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(14),
                image: const DecorationImage(
                  image: NetworkImage('https://picsum.photos/seed/staticmap/600/300'),
                  fit: BoxFit.cover,
                ),
              ),
              alignment: Alignment.center,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(8)),
                child: const Text('Driver is on the way (demo map)', style: TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ),
          if (order.status == OrderStatus.onDelivery)
            Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: const Row(
                children: [
                  CircleAvatar(radius: 22, backgroundColor: AppColors.primary, child: Icon(Icons.person, color: Colors.white)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Sok Dara', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('Delivery Driver · Motorbike', style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
                      ],
                    ),
                  ),
                  Icon(Icons.phone, color: AppColors.primary),
                ],
              ),
            ),
          OrderStatusStepper(current: order.status),
          const SizedBox(height: 12),
          if (canAdvance)
            CustomButton(
              label: 'Simulate next status (demo)',
              outlined: true,
              onPressed: () => context.read<OrderProvider>().advanceStatus(order.id),
            ),
        ],
      ),
    );
  }
}
