import 'package:flutter/material.dart';
import '../models/order.dart';
import '../utils/constants.dart';

class OrderStatusStepper extends StatelessWidget {
  final OrderStatus current;

  const OrderStatusStepper({super.key, required this.current});

  static const _flow = [
    OrderStatus.pending,
    OrderStatus.confirmed,
    OrderStatus.preparing,
    OrderStatus.readyForPickup,
    OrderStatus.onDelivery,
    OrderStatus.delivered,
  ];

  static const _icons = [
    Icons.receipt_long,
    Icons.check_circle_outline,
    Icons.soup_kitchen,
    Icons.shopping_bag_outlined,
    Icons.delivery_dining,
    Icons.home_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    if (current == OrderStatus.cancelled) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppColors.danger.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
        child: const Row(
          children: [
            Icon(Icons.cancel, color: AppColors.danger),
            SizedBox(width: 10),
            Text('This order has been cancelled', style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.w600)),
          ],
        ),
      );
    }

    final currentIndex = _flow.indexOf(current);

    return Column(
      children: List.generate(_flow.length, (i) {
        final done = i <= currentIndex;
        final isLast = i == _flow.length - 1;
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: done ? AppColors.primary : Colors.grey.shade300,
                    child: Icon(_icons[i], size: 16, color: Colors.white),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        color: i < currentIndex ? AppColors.primary : Colors.grey.shade300,
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24, top: 4),
                  child: Text(
                    _flow[i].label,
                    style: TextStyle(
                      fontWeight: i == currentIndex ? FontWeight.bold : FontWeight.normal,
                      color: done ? AppColors.textDark : AppColors.textGrey,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
