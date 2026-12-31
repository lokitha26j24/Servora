import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timeLabel,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String message;
  final String timeLabel;
  final bool isRead;

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      id: id,
      title: title,
      message: message,
      timeLabel: timeLabel,
      isRead: isRead ?? this.isRead,
    );
  }
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  List<AppNotification> _items = const [
    AppNotification(
      id: 'n1',
      title: 'Application Update (Demo)',
      message: 'Your Aadhaar Services request is currently Under Review.',
      timeLabel: '2h ago',
    ),
    AppNotification(
      id: 'n2',
      title: 'Certificate Ready (Demo)',
      message: 'Your Birth Certificate is ready for digital download.',
      timeLabel: '1d ago',
      isRead: true,
    ),
    AppNotification(
      id: 'n3',
      title: 'New Welfare Scheme',
      message: 'Student Scholarship applications are now open for this term.',
      timeLabel: '3d ago',
    ),
  ];

  void _markAllRead() {
    setState(() {
      _items = _items.map((n) => n.copyWith(isRead: true)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: _markAllRead,
            child: const Text(
              'Mark all read',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: _items.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = _items[index];
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      (item.isRead
                              ? AppColors.borderLight
                              : colorScheme.primary)
                          .withValues(alpha: 0.14),
                  child: Icon(
                    item.isRead
                        ? Icons.notifications_none_rounded
                        : Icons.notifications_active_rounded,
                    color: item.isRead
                        ? AppColors.textSecondaryLight
                        : colorScheme.primary,
                  ),
                ),
                title: Text(item.title, style: textTheme.titleMedium),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(item.message, style: textTheme.bodyMedium),
                    const SizedBox(height: 4),
                    Text(item.timeLabel, style: textTheme.labelMedium),
                  ],
                ),
                onTap: () {
                  setState(() {
                    _items = [
                      for (var i = 0; i < _items.length; i++)
                        i == index
                            ? _items[i].copyWith(isRead: true)
                            : _items[i],
                    ];
                  });
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
