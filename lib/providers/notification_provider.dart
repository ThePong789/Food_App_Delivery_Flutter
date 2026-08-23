import 'package:flutter/material.dart';
import '../models/app_notification.dart';

class NotificationProvider extends ChangeNotifier {
  final List<AppNotification> _notifications = [
    AppNotification(
      id: 'n1',
      title: 'Welcome!',
      message: 'Thanks for joining our Food Delivery App. Explore restaurants near you.',
      time: DateTime.now().subtract(const Duration(hours: 2)),
      type: 'promotion',
    ),
    AppNotification(
      id: 'n2',
      title: 'Weekend Promotion',
      message: 'Use code WELCOME10 to get 10% off your first order.',
      time: DateTime.now().subtract(const Duration(hours: 5)),
      type: 'promotion',
    ),
  ];

  List<AppNotification> get notifications => List.unmodifiable(_notifications.reversed);

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  void addNotification({required String title, required String message, String type = 'order'}) {
    _notifications.add(AppNotification(
      id: 'n${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      message: message,
      time: DateTime.now(),
      type: type,
    ));
    notifyListeners();
  }

  void markRead(String id) {
    final n = _notifications.where((n) => n.id == id);
    if (n.isNotEmpty) {
      n.first.isRead = true;
      notifyListeners();
    }
  }

  void markAllRead() {
    for (final n in _notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }
}
