import 'package:flutter/material.dart';

class CivicService {
  const CivicService({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
    required this.processingTime,
    required this.requirements,
  });

  final String id;
  final String title;
  final String description;
  final String category;
  final IconData icon;
  final String processingTime;
  final List<String> requirements;

  static const List<String> categories = [
    'All',
    'Identity Services',
    'Certificates',
    'Welfare Schemes',
    'Public Services',
  ];

  static const List<CivicService> samples = [
    CivicService(
      id: 'aadhaar',
      title: 'Aadhaar Services',
      description: 'Update address, phone number, or download your e-Aadhaar.',
      category: 'Identity Services',
      icon: Icons.fingerprint_rounded,
      processingTime: '3-5 days',
      requirements: [
        'Aadhaar number or enrollment ID',
        'Registered mobile number for OTP',
      ],
    ),
    CivicService(
      id: 'pan-card',
      title: 'PAN Card Services',
      description: 'Apply for a new PAN card or request detail corrections.',
      category: 'Identity Services',
      icon: Icons.credit_card_outlined,
      processingTime: '5-7 days',
      requirements: ['Aadhaar or passport copy', 'Passport-size photograph'],
    ),
    CivicService(
      id: 'voter-id',
      title: 'Voter ID Services',
      description: 'Register as a voter or request polling station updates.',
      category: 'Identity Services',
      icon: Icons.how_to_vote_outlined,
      processingTime: '5-7 days',
      requirements: ['Government photo ID', 'Proof of residence'],
    ),
    CivicService(
      id: 'birth-cert',
      title: 'Birth Certificate',
      description: 'Apply for a certified digital copy of a birth record.',
      category: 'Certificates',
      icon: Icons.description_outlined,
      processingTime: '2-4 days',
      requirements: ['Hospital birth record', 'Parent ID proof'],
    ),
    CivicService(
      id: 'income-cert',
      title: 'Income Certificate',
      description: 'Obtain an official income certificate for applications.',
      category: 'Certificates',
      icon: Icons.receipt_long_outlined,
      processingTime: '3-5 days',
      requirements: ['Salary slip or tax return', 'Address proof'],
    ),
    CivicService(
      id: 'pension',
      title: 'Senior Welfare Grant',
      description: 'Check eligibility and submit a monthly assistance request.',
      category: 'Welfare Schemes',
      icon: Icons.volunteer_activism_outlined,
      processingTime: '7-10 days',
      requirements: ['Age proof (60+ years)', 'Bank account details'],
    ),
    CivicService(
      id: 'scholarship',
      title: 'Student Scholarship',
      description: 'Apply for merit and need-based education assistance.',
      category: 'Welfare Schemes',
      icon: Icons.school_outlined,
      processingTime: '10-14 days',
      requirements: ['Enrollment certificate', 'Income certificate'],
    ),
    CivicService(
      id: 'water-bill',
      title: 'Water & Sanitation',
      description: 'View bills, pay dues, or report a local supply issue.',
      category: 'Public Services',
      icon: Icons.water_drop_outlined,
      processingTime: 'Instant',
      requirements: ['Consumer account number'],
    ),
    CivicService(
      id: 'grievance',
      title: 'Civic Grievance',
      description: 'Report road, lighting, or waste issues to your ward.',
      category: 'Public Services',
      icon: Icons.report_problem_outlined,
      processingTime: '2-3 days',
      requirements: ['Location details', 'Short issue description'],
    ),
  ];
}
