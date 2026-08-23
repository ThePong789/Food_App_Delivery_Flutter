import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/restaurant_provider.dart';
import '../../utils/constants.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<OrderProvider>();
    final restaurantProvider = context.watch<RestaurantProvider>();

    final totalSales = orderProvider.salesByRestaurant.values.fold(0.0, (a, b) => a + b);
    final popularFoods = orderProvider.popularFoodCount.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final topRestaurants = orderProvider.salesByRestaurant.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Overview', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.6,
            children: [
              _statCard('Total Sales', '\$${totalSales.toStringAsFixed(2)}', Icons.attach_money, AppColors.success),
              _statCard('Total Orders', '${orderProvider.totalOrdersCount}', Icons.receipt_long, AppColors.primary),
              _statCard('Active Orders', '${orderProvider.activeOrders.length}', Icons.local_shipping_outlined, AppColors.warning),
              _statCard('Restaurants', '${restaurantProvider.restaurants.length}', Icons.storefront_outlined, AppColors.secondary),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Popular Food Report', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          if (popularFoods.isEmpty)
            const Text('No order data yet.', style: TextStyle(color: AppColors.textGrey))
          else
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: popularFoods.take(5).map((e) {
                  return ListTile(
                    leading: const Icon(Icons.local_fire_department, color: AppColors.primary),
                    title: Text(e.key),
                    trailing: Text('${e.value} sold'),
                  );
                }).toList(),
              ),
            ),
          const SizedBox(height: 24),
          const Text('Top Restaurants (Sales)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          if (topRestaurants.isEmpty)
            const Text('No sales data yet.', style: TextStyle(color: AppColors.textGrey))
          else
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: topRestaurants.map((e) {
                  return ListTile(
                    leading: const Icon(Icons.store, color: AppColors.secondary),
                    title: Text(e.key),
                    trailing: Text('\$${e.value.toStringAsFixed(2)}'),
                  );
                }).toList(),
              ),
            ),
          const SizedBox(height: 24),
          const Text('Order Status Breakdown', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                _statusRow('Active', orderProvider.activeOrders.length, AppColors.warning),
                _statusRow('Completed', orderProvider.completedOrders.length, AppColors.success),
                _statusRow('Cancelled', orderProvider.cancelledOrders.length, AppColors.danger),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
        ],
      ),
    );
  }

  Widget _statusRow(String label, int count, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          CircleAvatar(radius: 4, backgroundColor: color),
          const SizedBox(width: 10),
          Expanded(child: Text(label)),
          Text('$count', style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
