import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../models/service_application.dart';
import '../services/application_service.dart';
import '../services/auth_service.dart';

class ApplicationTrackingScreen extends StatefulWidget {
  const ApplicationTrackingScreen({super.key});

  @override
  State<ApplicationTrackingScreen> createState() =>
      _ApplicationTrackingScreenState();
}

class _ApplicationTrackingScreenState extends State<ApplicationTrackingScreen> {
  final _searchController = TextEditingController();
  List<ServiceApplication> _applications = [];
  ServiceApplication? _searchResult;
  String? _searchMessage;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadApplications();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadApplications() async {
    final username = AuthService.instance.currentUser?.username ?? 'guest';
    final items = await ApplicationService.instance.listForUser(username);
    if (!mounted) return;
    setState(() {
      _applications = items;
      _loading = false;
    });
  }

  Future<void> _searchByReference() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      setState(() {
        _searchResult = null;
        _searchMessage = 'Enter a reference number to search.';
      });
      return;
    }

    final found = await ApplicationService.instance.findByReference(query);
    if (!mounted) return;
    setState(() {
      _searchResult = found;
      _searchMessage = found == null
          ? 'No application found for "$query".'
          : null;
    });
  }

  String _formatDate(DateTime date) {
    final local = date.toLocal();
    final day = local.day.toString().padLeft(2, '0');
    final month = local.month.toString().padLeft(2, '0');
    return '$day/$month/${local.year}';
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return AppColors.success;
      case 'under review':
        return AppColors.warning;
      case 'rejected':
        return AppColors.error;
      default:
        return AppColors.secondary;
    }
  }

  Widget _buildApplicationCard({
    required String referenceNumber,
    required String serviceTitle,
    required DateTime submittedAt,
    required String status,
    bool isDemo = false,
  }) {
    final textTheme = Theme.of(context).textTheme;
    final color = _statusColor(status);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(serviceTitle, style: textTheme.titleMedium),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$status (Demo)',
                    style: textTheme.labelMedium?.copyWith(color: color),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Reference: $referenceNumber',
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Submitted: ${_formatDate(submittedAt)}'
              '${isDemo ? ' • Sample entry' : ''}',
              style: textTheme.labelMedium,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Track Application')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              color: AppColors.warning.withValues(alpha: 0.08),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline_rounded,
                      color: AppColors.warning,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Demo notice: Application statuses shown here are simulated for demonstration.',
                        style: textTheme.labelMedium?.copyWith(
                          color: AppColors.warning,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      labelText: 'Reference Number',
                      hintText: 'SRV-YYYYMMDD-XXXXXX',
                      prefixIcon: Icon(Icons.search_rounded),
                    ),
                    textCapitalization: TextCapitalization.characters,
                    onSubmitted: (_) => _searchByReference(),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _searchByReference,
                  child: const Text('Track'),
                ),
              ],
            ),
            if (_searchMessage != null) ...[
              const SizedBox(height: 12),
              Text(_searchMessage!, style: textTheme.bodyMedium),
            ],
            if (_searchResult != null) ...[
              const SizedBox(height: 16),
              Text('Search Result', style: textTheme.titleMedium),
              const SizedBox(height: 8),
              _buildApplicationCard(
                referenceNumber: _searchResult!.referenceNumber,
                serviceTitle: _searchResult!.serviceTitle,
                submittedAt: _searchResult!.createdAt,
                status: _searchResult!.status,
              ),
            ],
            const SizedBox(height: 20),
            Text('Your Applications', style: textTheme.titleMedium),
            const SizedBox(height: 10),
            if (_loading)
              const Center(child: CircularProgressIndicator())
            else if (_applications.isEmpty) ...[
              _buildApplicationCard(
                referenceNumber: 'SRV-DEMO-000101',
                serviceTitle: 'Aadhaar Services',
                submittedAt: DateTime(2026, 12, 20),
                status: 'Under Review',
                isDemo: true,
              ),
              const SizedBox(height: 12),
              _buildApplicationCard(
                referenceNumber: 'SRV-DEMO-000102',
                serviceTitle: 'Birth Certificate',
                submittedAt: DateTime(2026, 12, 15),
                status: 'Approved',
                isDemo: true,
              ),
            ] else
              for (final app in _applications) ...[
                _buildApplicationCard(
                  referenceNumber: app.referenceNumber,
                  serviceTitle: app.serviceTitle,
                  submittedAt: app.createdAt,
                  status: app.status,
                ),
                const SizedBox(height: 12),
              ],
          ],
        ),
      ),
    );
  }
}
