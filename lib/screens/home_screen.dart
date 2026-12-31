import 'package:flutter/material.dart';

import '../core/constants/app_strings.dart';
import '../core/theme/app_colors.dart';
import '../models/civic_service.dart';
import '../services/auth_service.dart';
import '../widgets/responsive_container.dart';
import '../widgets/service_card.dart';
import '../widgets/service_search_delegate.dart';
import 'application_history_screen.dart';
import 'application_tracking_screen.dart';
import 'community_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'service_detail_screen.dart';
import 'welcome_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'All';

  List<CivicService> get _filteredServices {
    if (_selectedCategory == 'All') return CivicService.samples;
    return CivicService.samples
        .where((s) => s.category == _selectedCategory)
        .toList();
  }

  Future<void> _logout() async {
    await AuthService.instance.logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
      (route) => false,
    );
  }

  void _showHelpDeskDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Citizen Help Desk'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Helpline: 1800-000-1234 (Demo)'),
            SizedBox(height: 6),
            Text('Hours: Mon–Sat, 9:00 AM – 6:00 PM'),
            SizedBox(height: 6),
            Text('Email: support@servora.example.gov'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final userName = AuthService.instance.currentUser?.fullName ?? 'Citizen';

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.homeTitle),
        actions: [
          IconButton(
            tooltip: 'Search services',
            onPressed: () {
              showSearch<CivicService?>(
                context: context,
                delegate: ServiceSearchDelegate(),
              );
            },
            icon: const Icon(Icons.search_rounded),
          ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const NotificationsScreen(),
                ),
              );
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            tooltip: 'Community',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const CommunityScreen(),
                ),
              );
            },
            icon: const Icon(Icons.forum_outlined),
          ),
          IconButton(
            tooltip: 'Profile',
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
              );
              if (mounted) setState(() {});
            },
            icon: const Icon(Icons.person_outline_rounded),
          ),
          IconButton(
            tooltip: 'Logout',
            onPressed: _logout,
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: ResponsiveContainer(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                color: AppColors.primary,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome, $userName',
                        style: textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        AppStrings.homeSubtitle,
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text('Quick Actions', style: textTheme.titleMedium),
              const SizedBox(height: 10),
              Row(
                children: [
                  _QuickActionTile(
                    icon: Icons.edit_document,
                    label: 'Apply',
                    onTap: () {
                      showSearch<CivicService?>(
                        context: context,
                        delegate: ServiceSearchDelegate(),
                      );
                    },
                  ),
                  const SizedBox(width: 10),
                  _QuickActionTile(
                    icon: Icons.track_changes_rounded,
                    label: 'Track',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ApplicationTrackingScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 10),
                  _QuickActionTile(
                    icon: Icons.history_rounded,
                    label: 'History',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ApplicationHistoryScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 10),
                  _QuickActionTile(
                    icon: Icons.support_agent_rounded,
                    label: 'Help',
                    onTap: _showHelpDeskDialog,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text('Service Categories', style: textTheme.titleMedium),
              const SizedBox(height: 10),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: CivicService.categories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = CivicService.categories[index];
                    return ChoiceChip(
                      label: Text(category),
                      selected: _selectedCategory == category,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = category),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              Text('Popular Services', style: textTheme.titleMedium),
              const SizedBox(height: 10),
              for (final service in _filteredServices) ...[
                ServiceCard(
                  service: service,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ServiceDetailScreen(service: service),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Expanded(
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: colorScheme.primary, size: 22),
                const SizedBox(height: 6),
                Text(
                  label,
                  style: textTheme.labelMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
