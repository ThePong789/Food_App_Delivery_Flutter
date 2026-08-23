import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/notification_provider.dart';
import '../../utils/constants.dart';
import '../../widgets/empty_state.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotificationProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (provider.unreadCount > 0)
            TextButton(
              onPressed: () => context.read<NotificationProvider>().markAllRead(),
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: provider.notifications.isEmpty
          ? const EmptyState(icon: Icons.notifications_none, title: 'No notifications', message: 'You will see order updates and promotions here.')
          : ListView.separated(
              itemCount: provider.notifications.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final n = provider.notifications[index];
                return ListTile(
                  onTap: () => context.read<NotificationProvider>().markRead(n.id),
                  tileColor: n.isRead ? null : AppColors.primary.withOpacity(0.04),
                  leading: CircleAvatar(
                    backgroundColor: _typeColor(n.type).withOpacity(0.1),
                    child: Icon(_typeIcon(n.type), color: _typeColor(n.type), size: 20),
                  ),
                  title: Text(n.title, style: TextStyle(fontWeight: n.isRead ? FontWeight.normal : FontWeight.bold)),
                  subtitle: Text(n.message, maxLines: 2, overflow: TextOverflow.ellipsis),
                  trailing: Text(_timeAgo(n.time), style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
                );
              },
            ),
    );
  }

  IconData _typeIcon(String type) {
    switch (type) {
      case 'promotion':
        return Icons.local_offer;
      case 'payment':
        return Icons.payment;
      default:
        return Icons.receipt_long;
    }
  }

  Color _typeColor(String type) {
    switch (type) {
      case 'promotion':
        return AppColors.warning;
      case 'payment':
        return AppColors.secondary;
      default:
        return AppColors.primary;
    }
  }

  String _timeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
