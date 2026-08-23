class AppNotification {
  final String id;
  final String title;
  final String message;
  final DateTime time;
  final String type; // order, promotion, payment
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    this.type = 'order',
    this.isRead = false,
  });
}
