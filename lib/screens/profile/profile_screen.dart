import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../utils/constants.dart';
import '../auth/login_screen.dart';
import '../checkout/address_screen.dart';
import 'edit_profile_screen.dart';
import '../admin/admin_dashboard_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final orderProvider = context.watch<OrderProvider>();
    final favorites = context.watch<FavoriteProvider>();
    final user = auth.currentUser;

    if (user == null) {
      return const Scaffold(body: Center(child: Text('Not logged in')));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: AppColors.primary.withOpacity(0.15),
                backgroundImage: user.profilePhoto != null ? NetworkImage(user.profilePhoto!) : null,
                child: user.profilePhoto == null
                    ? Text(user.fullName.isNotEmpty ? user.fullName[0].toUpperCase() : '?',
                        style: const TextStyle(fontSize: 24, color: AppColors.primary, fontWeight: FontWeight.bold))
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.fullName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(user.email, style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
                    if (user.isAdmin)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                        child: const Text('Admin', style: TextStyle(fontSize: 11, color: AppColors.secondary)),
                      ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EditProfileScreen())),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _statCard('Total Orders', '${orderProvider.totalOrdersCount}'),
              const SizedBox(width: 12),
              _statCard('Total Spent', '\$${orderProvider.totalSpending.toStringAsFixed(2)}'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _statCard('Active Orders', '${orderProvider.activeOrders.length}'),
              const SizedBox(width: 12),
              _statCard('Favorites', '${favorites.favoriteRestaurantIds.length + favorites.favoriteFoodIds.length}'),
            ],
          ),
          const SizedBox(height: 24),
          if (user.isAdmin)
            _menuTile(context, Icons.dashboard_outlined, 'Admin Dashboard', () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AdminDashboardScreen()))),
          _menuTile(context, Icons.location_on_outlined, 'Delivery Addresses', () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddressScreen()))),
          _menuTile(context, Icons.lock_outline, 'Change Password', () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EditProfileScreen(showPasswordOnly: true)))),
          _menuTile(context, Icons.help_outline, 'Help & Support', () {}),
          _menuTile(context, Icons.info_outline, 'About This App', () {}),
          const SizedBox(height: 12),
          _menuTile(
            context,
            Icons.logout,
            'Logout',
            () {
              context.read<AuthProvider>().logout();
              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const LoginScreen()), (route) => false);
            },
            color: AppColors.danger,
          ),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
          ],
        ),
      ),
    );
  }

  Widget _menuTile(BuildContext context, IconData icon, String title, VoidCallback onTap, {Color? color}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: color ?? AppColors.textDark),
        title: Text(title, style: TextStyle(color: color)),
        trailing: const Icon(Icons.chevron_right, color: AppColors.textGrey),
        onTap: onTap,
      ),
    );
  }
}
