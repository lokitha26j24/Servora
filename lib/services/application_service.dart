import 'dart:math';

import '../models/civic_service.dart';
import '../models/service_application.dart';
import '../repositories/application_repository.dart';
import '../widgets/personal_details_form.dart';

class ApplicationService {
  ApplicationService._();

  static final ApplicationService instance = ApplicationService._();

  ApplicationRepository _repository = SqliteApplicationRepository();
  final Random _random = Random.secure();

  void setRepository(ApplicationRepository repository) {
    _repository = repository;
  }

  String _generateReferenceNumber(DateTime timestamp) {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final datePart =
        '${timestamp.year.toString().padLeft(4, '0')}'
        '${timestamp.month.toString().padLeft(2, '0')}'
        '${timestamp.day.toString().padLeft(2, '0')}';
    final code = List.generate(
      6,
      (_) => chars[_random.nextInt(chars.length)],
    ).join();
    return 'SRV-$datePart-$code';
  }

  Future<ServiceApplication> submit({
    required CivicService service,
    required PersonalDetailsData details,
    required String username,
  }) async {
    final now = DateTime.now().toUtc();
    var ref = _generateReferenceNumber(now);
    while (await _repository.findByReference(ref) != null) {
      ref = _generateReferenceNumber(now);
    }

    final application = ServiceApplication(
      referenceNumber: ref,
      serviceId: service.id,
      serviceTitle: service.title,
      username: username.trim().isEmpty ? 'guest' : username.trim(),
      fullName: details.fullName,
      dateOfBirth: details.dateOfBirth,
      email: details.email,
      phone: details.phone,
      address: details.address,
      status: 'Submitted',
      createdAt: now,
    );
    return _repository.insert(application);
  }

  Future<List<ServiceApplication>> listForUser(String username) {
    return _repository.listByUsername(username);
  }

  Future<ServiceApplication?> findByReference(String referenceNumber) {
    return _repository.findByReference(referenceNumber);
  }

  Future<void> clear() => _repository.clear();
}
