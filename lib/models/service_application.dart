class ServiceApplication {
  const ServiceApplication({
    this.id,
    required this.referenceNumber,
    required this.serviceId,
    required this.serviceTitle,
    required this.username,
    required this.fullName,
    required this.dateOfBirth,
    required this.email,
    required this.phone,
    required this.address,
    this.status = 'Submitted',
    required this.createdAt,
  });

  final int? id;
  final String referenceNumber;
  final String serviceId;
  final String serviceTitle;
  final String username;
  final String fullName;
  final String dateOfBirth;
  final String email;
  final String phone;
  final String address;
  final String status;
  final DateTime createdAt;

  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'reference_number': referenceNumber,
      'service_id': serviceId,
      'service_title': serviceTitle,
      'username': username,
      'full_name': fullName,
      'date_of_birth': dateOfBirth,
      'email': email,
      'phone': phone,
      'address': address,
      'status': status,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory ServiceApplication.fromMap(Map<String, Object?> map) {
    return ServiceApplication(
      id: map['id'] as int?,
      referenceNumber: map['reference_number'] as String,
      serviceId: map['service_id'] as String,
      serviceTitle: map['service_title'] as String,
      username: map['username'] as String,
      fullName: map['full_name'] as String,
      dateOfBirth: map['date_of_birth'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String,
      address: map['address'] as String,
      status: map['status'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}
