import 'package:flutter/material.dart';

class CivicService {
  const CivicService({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
    required this.processingTime,
  });

  final String id;
  final String title;
  final String description;
  final String category;
  final IconData icon;
  final String processingTime;

  static const List<String> categories = [
    'All',
    'Identity',
    'Certificates',
    'Utilities',
    'Welfare',
  ];

  static const List<CivicService> samples = [
    CivicService(
      id: 'id-card',
      title: 'Citizen ID Update',
      description: 'Update address, phone, or photo on your citizen profile.',
      category: 'Identity',
      icon: Icons.badge_outlined,
      processingTime: '3-5 days',
    ),
    CivicService(
      id: 'birth-cert',
      title: 'Birth Certificate',
      description: 'Apply for a certified digital copy of a birth record.',
      category: 'Certificates',
      icon: Icons.description_outlined,
      processingTime: '2-4 days',
    ),
    CivicService(
      id: 'water-bill',
      title: 'Water & Sanitation',
      description: 'View bills, pay dues, or report a local supply issue.',
      category: 'Utilities',
      icon: Icons.water_drop_outlined,
      processingTime: 'Instant',
    ),
    CivicService(
      id: 'pension',
      title: 'Senior Welfare Grant',
      description: 'Check eligibility and submit a monthly assistance request.',
      category: 'Welfare',
      icon: Icons.volunteer_activism_outlined,
      processingTime: '7-10 days',
    ),
  ];
}
