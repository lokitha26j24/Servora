import 'package:flutter/material.dart';

import '../models/civic_service.dart';
import '../widgets/service_card.dart';
import 'service_detail_screen.dart';

class ServiceSearchScreen extends StatefulWidget {
  const ServiceSearchScreen({super.key});

  @override
  State<ServiceSearchScreen> createState() => _ServiceSearchScreenState();
}

class _ServiceSearchScreenState extends State<ServiceSearchScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CivicService> get _results {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return const [];
    return CivicService.samples.where((service) {
      return '${service.title} ${service.description} ${service.category} '
              '${service.requirements.join(' ')} '
              '${service.eligibility.join(' ')} '
              '${service.procedure.join(' ')}'
          .toLowerCase()
          .contains(query);
    }).toList();
  }

  void _open(CivicService service) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ServiceDetailScreen(service: service),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Scaffold(
      appBar: AppBar(title: const Text('Search Services')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              controller: _searchController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Search all civic services',
                hintText: 'Name, category, document, or requirement',
                prefixIcon: Icon(Icons.search_rounded),
              ),
              textInputAction: TextInputAction.search,
              onChanged: (value) => setState(() => _query = value),
            ),
            const SizedBox(height: 16),
            if (_query.trim().isEmpty)
              const Text('Search across every civic service.')
            else if (results.isEmpty)
              const Text('No services match your search.')
            else
              for (final service in results) ...[
                ServiceCard(service: service, onTap: () => _open(service)),
                const SizedBox(height: 12),
              ],
          ],
        ),
      ),
    );
  }
}
