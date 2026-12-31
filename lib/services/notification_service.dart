import '../models/in_app_notification.dart';
import '../models/service_application.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final List<InAppNotification> _notifications = [
    InAppNotification(
      id: 'welcome',
      title: 'Welcome to Servora',
      message: 'Search civic services, apply, and track your applications.',
      createdAt: DateTime(2026, 12, 31),
    ),
    InAppNotification(
      id: 'tracking',
      title: 'Application tracking is ready',
      message: 'Use a reference number to check your application status.',
      createdAt: DateTime(2026, 12, 30),
    ),
  ];

  List<InAppNotification> get notifications =>
      List<InAppNotification>.unmodifiable(_notifications);

  int get unreadCount =>
      _notifications.where((notification) => !notification.isRead).length;

  void addApplicationSubmitted(ServiceApplication application) {
    _notifications.insert(
      0,
      InAppNotification(
        id: 'application-${application.referenceNumber}',
        title: 'Application submitted',
        message:
            '${application.serviceTitle} was submitted. Reference: ${application.referenceNumber}',
        createdAt: application.createdAt,
        serviceId: application.serviceId,
        referenceNumber: application.referenceNumber,
      ),
    );
  }

  void markAllRead() {
    for (var i = 0; i < _notifications.length; i++) {
      _notifications[i] = _notifications[i].copyWith(isRead: true);
    }
  }

  void clear() => _notifications.clear();
}
