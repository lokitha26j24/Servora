import 'package:flutter/material.dart';

import '../models/civic_service.dart';
import '../services/auth_service.dart';
import '../widgets/personal_details_form.dart';

class ApplicationFormScreen extends StatelessWidget {
  const ApplicationFormScreen({super.key, required this.service});

  final CivicService service;

  void _onSubmitted(BuildContext context, PersonalDetailsData data) {
    final refId = 'SRV-${DateTime.now().millisecondsSinceEpoch % 1000000}';
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Application Submitted'),
        content: Text(
          'Your ${service.title} application for ${data.fullName} has been recorded.\n\nReference ID: $refId',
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
