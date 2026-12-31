import 'package:flutter_test/flutter_test.dart';
import 'package:servora/models/service_application.dart';
import 'package:servora/services/notification_service.dart';

void main() {
  setUp(() {
    NotificationService.instance.clear();
  });

  test('application submission creates unread notification', () {
    final application = ServiceApplication(
      referenceNumber: 'SRV-20261231-ABC123',
      serviceId: 'aadhaar',
      serviceTitle: 'Aadhaar Services',
      username: 'citizen',
      fullName: 'Citizen One',
      dateOfBirth: '01/01/1990',
      email: 'citizen@example.com',
      phone: '9876543210',
      address: 'Civic Center',
      createdAt: DateTime.utc(2026, 12, 31),
    );

    NotificationService.instance.addApplicationSubmitted(application);

    expect(NotificationService.instance.unreadCount, 1);
    expect(
      NotificationService.instance.notifications.first.referenceNumber,
      application.referenceNumber,
    );
    NotificationService.instance.markAllRead();
    expect(NotificationService.instance.unreadCount, 0);
  });
}
