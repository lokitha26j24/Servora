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
    required this.eligibility,
    required this.procedure,
    required this.officialUrl,
  });

  final String id;
  final String title;
  final String description;
  final String category;
  final IconData icon;
  final String processingTime;
  final List<String> requirements;
  final List<String> eligibility;
  final List<String> procedure;
  final String officialUrl;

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
      eligibility: [
        'Indian residents with a valid Aadhaar number',
        'Active mobile number linked for OTP verification',
      ],
      procedure: [
        'Verify identity using Aadhaar OTP',
        'Submit updated details and supporting proof',
        'Download e-Aadhaar after confirmation',
      ],
      officialUrl: 'https://myaadhaar.uidai.gov.in',
    ),
    CivicService(
      id: 'pan-card',
      title: 'PAN Card Services',
      description: 'Apply for a new PAN card or request detail corrections.',
      category: 'Identity Services',
      icon: Icons.credit_card_outlined,
      processingTime: '5-7 days',
      requirements: ['Aadhaar or passport copy', 'Passport-size photograph'],
      eligibility: [
        'Individual citizens and taxpayers',
        'Valid identity and address proof required',
      ],
      procedure: [
        'Fill out the PAN application or correction form',
        'Upload identity proof and photograph',
        'Track status with acknowledgment number',
      ],
      officialUrl: 'https://www.incometax.gov.in',
    ),
    CivicService(
      id: 'voter-id',
      title: 'Voter ID Services',
      description: 'Register as a voter or request polling station updates.',
      category: 'Identity Services',
      icon: Icons.how_to_vote_outlined,
      processingTime: '5-7 days',
      requirements: ['Government photo ID', 'Proof of residence'],
      eligibility: [
        'Indian citizens aged 18 years or older',
        'Ordinary resident of the constituency',
      ],
      procedure: [
        'Select new registration or correction form',
        'Attach age and residence proof documents',
        'Complete verification by the local officer',
      ],
      officialUrl: 'https://voters.eci.gov.in',
    ),
    CivicService(
      id: 'birth-cert',
      title: 'Birth Certificate',
      description: 'Apply for a certified digital copy of a birth record.',
      category: 'Certificates',
      icon: Icons.description_outlined,
      processingTime: '2-4 days',
      requirements: ['Hospital birth record', 'Parent ID proof'],
      eligibility: [
        'Parents or legal guardians of the child',
        'Registered births within the municipal jurisdiction',
      ],
      procedure: [
        'Enter birth date, hospital, and parent details',
        'Upload hospital record and ID proof',
        'Download signed digital certificate',
      ],
      officialUrl: 'https://crsorgi.gov.in',
    ),
    CivicService(
      id: 'income-cert',
      title: 'Income Certificate',
      description: 'Obtain an official income certificate for applications.',
      category: 'Certificates',
      icon: Icons.receipt_long_outlined,
      processingTime: '3-5 days',
      requirements: ['Salary slip or tax return', 'Address proof'],
      eligibility: [
        'Resident citizens requiring income verification',
        'Valid annual income supporting documents',
      ],
      procedure: [
        'Submit household income declaration',
        'Upload salary slips or tax statements',
        'Receive certificate after revenue verification',
      ],
      officialUrl: 'https://services.india.gov.in',
    ),
    CivicService(
      id: 'pension',
      title: 'Senior Welfare Grant',
      description: 'Check eligibility and submit a monthly assistance request.',
      category: 'Welfare Schemes',
      icon: Icons.volunteer_activism_outlined,
      processingTime: '7-10 days',
      requirements: ['Age proof (60+ years)', 'Bank account details'],
      eligibility: [
        'Senior citizens aged 60 years and above',
        'Income below the state welfare threshold',
      ],
      procedure: [
        'Verify age and income eligibility',
        'Submit bank account details for direct transfer',
        'Track approval through the portal',
      ],
      officialUrl: 'https://nsap.nic.in',
    ),
    CivicService(
      id: 'scholarship',
      title: 'Student Scholarship',
      description: 'Apply for merit and need-based education assistance.',
      category: 'Welfare Schemes',
      icon: Icons.school_outlined,
      processingTime: '10-14 days',
      requirements: ['Enrollment certificate', 'Income certificate'],
      eligibility: [
        'Enrolled students in recognized institutions',
        'Meets academic merit or income criteria',
      ],
      procedure: [
        'Register student profile and institution details',
        'Upload enrollment and income certificates',
        'Await verification and disbursement',
      ],
      officialUrl: 'https://scholarships.gov.in',
    ),
    CivicService(
      id: 'water-bill',
      title: 'Water & Sanitation',
      description: 'View bills, pay dues, or report a local supply issue.',
      category: 'Public Services',
      icon: Icons.water_drop_outlined,
      processingTime: 'Instant',
      requirements: ['Consumer account number'],
      eligibility: [
        'Registered municipal water consumers',
        'Local residents reporting supply issues',
      ],
      procedure: [
        'Enter consumer account number',
        'Review current bill or issue status',
        'Complete payment or submit complaint',
      ],
      officialUrl: 'https://services.india.gov.in',
    ),
    CivicService(
      id: 'grievance',
      title: 'Civic Grievance',
      description: 'Report road, lighting, or waste issues to your ward.',
      category: 'Public Services',
      icon: Icons.report_problem_outlined,
      processingTime: '2-3 days',
      requirements: ['Location details', 'Short issue description'],
      eligibility: [
        'Any citizen within the municipal ward',
        'Valid location and contact information',
      ],
      procedure: [
        'Select issue category and ward location',
        'Describe the problem concisely',
        'Track resolution updates with ticket ID',
      ],
      officialUrl: 'https://pgportal.gov.in',
    ),
  ];
}
