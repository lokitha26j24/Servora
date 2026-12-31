import 'package:flutter/material.dart';

import '../models/civic_service.dart';
import '../models/in_app_notification.dart';
import '../services/notification_service.dart';
import 'application_tracking_screen.dart';
import 'service_detail_screen.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    NotificationService.instance.markAllRead();
  }

  String _formatDate(DateTime date) {
    final local = date.toLocal();
    return '${local.day.toString().padLeft(2, '0')}/'
        '${local.month.toString().padLeft(2, '0')}/${local.year} '
        '${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}';
  }

  void _open(InAppNotification notification) {
    if (notification.serviceId != null) {
      final service = CivicService.samples.where(
        (item) => item.id == notification.serviceId,
      );
      if (service.isNotEmpty) {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ServiceDetailScreen(service: service.first),
          ),
        );
        return;
      }
    }
    if (notification.referenceNumber != null) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const ApplicationTrackingScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifications = NotificationService.instance.notifications;
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: notifications.isEmpty
          ? const Center(child: Text('No notifications yet.'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: notifications.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final notification = notifications[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.notifications_outlined),
                    title: Text(notification.title),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(notification.message),
                        const SizedBox(height: 6),
                        Text(
                          _formatDate(notification.createdAt),
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                    onTap: () => _open(notification),
                  ),
                );
              },
            ),
    );
  }
}
