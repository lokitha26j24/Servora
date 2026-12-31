import 'package:flutter/material.dart';

import '../models/civic_service.dart';
import '../services/application_service.dart';
import '../services/auth_service.dart';
import '../services/notification_service.dart';
import '../widgets/personal_details_form.dart';

class ApplicationFormScreen extends StatelessWidget {
  const ApplicationFormScreen({super.key, required this.service});

  final CivicService service;

  Future<void> _onSubmitted(
    BuildContext context,
    PersonalDetailsData data,
  ) async {
    final username = AuthService.instance.currentUser?.username ?? 'guest';
    final saved = await ApplicationService.instance.submit(
      service: service,
      details: data,
      username: username,
    );
    NotificationService.instance.addApplicationSubmitted(saved);
    if (!context.mounted) return;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Application Submitted'),
        content: Text(
          'Your ${service.title} application for ${saved.fullName} has been saved.\n\n'
          'Reference ID: ${saved.referenceNumber}',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService.instance.currentUser;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Apply: ${service.title}')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Personal Details', style: textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                'Please verify your details before submitting your application.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              PersonalDetailsForm(
                initialName: user?.fullName ?? '',
                initialEmail: user?.email ?? '',
                initialPhone: user?.phone ?? '',
                onSubmit: (data) => _onSubmitted(context, data),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
