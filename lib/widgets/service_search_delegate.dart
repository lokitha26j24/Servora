import 'package:flutter/material.dart';

import '../models/civic_service.dart';
import '../screens/service_detail_screen.dart';
import 'service_card.dart';

class ServiceSearchDelegate extends SearchDelegate<CivicService?> {
  ServiceSearchDelegate()
    : super(searchFieldLabel: 'Search all civic services');

  List<CivicService> _filter(String rawQuery) {
    final q = rawQuery.trim().toLowerCase();
    if (q.isEmpty) return CivicService.samples;
    return CivicService.samples.where((service) {
      return service.title.toLowerCase().contains(q) ||
          service.description.toLowerCase().contains(q) ||
          service.category.toLowerCase().contains(q) ||
          service.requirements.any((r) => r.toLowerCase().contains(q)) ||
          service.eligibility.any((e) => e.toLowerCase().contains(q));
    }).toList();
  }

  Widget _buildList(BuildContext context) {
    final results = _filter(query);
    if (results.isEmpty) {
      return const Center(child: Text('No matching civic services found.'));
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: results.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final service = results[index];
        return ServiceCard(
          service: service,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => ServiceDetailScreen(service: service),
              ),
            );
          },
        );
      },
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          tooltip: 'Clear search',
          onPressed: () => query = '',
          icon: const Icon(Icons.clear_rounded),
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      tooltip: 'Back',
      onPressed: () => close(context, null),
      icon: const Icon(Icons.arrow_back_rounded),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildList(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildList(context);
}
