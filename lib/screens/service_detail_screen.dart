import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../models/civic_service.dart';

class ServiceDetailScreen extends StatelessWidget {
  const ServiceDetailScreen({super.key, required this.service});

  final CivicService service;

  Widget _buildBulletSection({
    required BuildContext context,
    required String title,
    required List<String> items,
    required IconData icon,
    bool numbered = false,
  }) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: textTheme.titleMedium),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                for (var i = 0; i < items.length; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (numbered)
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: AppColors.secondary.withValues(
                              alpha: 0.12,
                            ),
                            child: Text(
                              '${i + 1}',
                              style: textTheme.labelMedium?.copyWith(
                                color: AppColors.secondary,
                              ),
                            ),
                          )
                        else
                          Icon(icon, size: 18, color: AppColors.secondary),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(items[i], style: textTheme.bodyMedium),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(service.title)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            service.icon,
                            size: 32,
                            color: colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(service.title, style: textTheme.titleLarge),
                              const SizedBox(height: 4),
                              Text(
                                service.category,
                                style: textTheme.labelMedium?.copyWith(
                                  color: AppColors.secondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(service.description, style: textTheme.bodyLarge),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule_rounded,
                          size: 16,
                          color: AppColors.secondary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Estimated processing: ${service.processingTime}',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            _buildBulletSection(
              context: context,
              title: 'Eligibility',
              items: service.eligibility,
              icon: Icons.verified_user_outlined,
            ),
            const SizedBox(height: 20),
            _buildBulletSection(
              context: context,
              title: 'Required Documents',
              items: service.requirements,
              icon: Icons.check_circle_outline_rounded,
            ),
            const SizedBox(height: 20),
            _buildBulletSection(
              context: context,
              title: 'Procedure',
              items: service.procedure,
              icon: Icons.format_list_numbered_rounded,
              numbered: true,
            ),
            const SizedBox(height: 20),
            Text('Official Link', style: textTheme.titleMedium),
            const SizedBox(height: 10),
            Card(
              child: ListTile(
                leading: Icon(Icons.public_rounded, color: colorScheme.primary),
                title: Text(
                  service.officialUrl,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
                trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Official URL: ${service.officialUrl}'),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Application for ${service.title} coming soon.',
                    ),
                  ),
                );
              },
              child: const Text('Apply Now'),
            ),
          ],
        ),
      ),
    );
  }
}
