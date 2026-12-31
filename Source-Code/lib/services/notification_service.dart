import 'package:flutter/material.dart';

class AppNotification {
  final String id;
  final String category;
  final String title;
  final String message;
  final String timeAgo;
  final IconData icon;
  bool isRead;

  AppNotification({
    required this.id,
    required this.category,
    required this.title,
    required this.message,
    required this.timeAgo,
    required this.icon,
    this.isRead = false,
  });
}

class NotificationService extends ChangeNotifier {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final List<AppNotification> _notifications = [
    AppNotification(
      id: '1',
      category: 'Legal Update',
      title: 'Digital Traffic Documents Valid Nationwide',
      message:
          'Keep your Driving Licence and RC in DigiLocker or mParivahan for hassle-free verification.',
      timeAgo: '2h ago',
      icon: Icons.gavel_rounded,
    ),
    AppNotification(
      id: '2',
      category: 'Learning Reminder',
      title: 'Continue Your Legal Rights Module',
      message:
          'You are 1 step away from completing the Fundamental & Women’s Rights guide.',
      timeAgo: '5h ago',
      icon: Icons.menu_book_rounded,
    ),
    AppNotification(
      id: '3',
      category: 'Safety Alert',
      title: 'Beware of UPI & OTP Scams',
      message:
          'Never share OTPs or UPI PINs. Report financial cyber fraud immediately on 1930.',
      timeAgo: '1d ago',
      icon: Icons.warning_amber_rounded,
    ),
  ];

  List<AppNotification> get notifications => List.unmodifiable(_notifications);

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  void markAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index >= 0 && !_notifications[index].isRead) {
      _notifications[index].isRead = true;
      notifyListeners();
    }
  }

  void markAllAsRead() {
    for (final n in _notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }
}
