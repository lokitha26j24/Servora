import 'package:flutter_test/flutter_test.dart';
import 'package:servora/models/civic_service.dart';
import 'package:servora/repositories/application_repository.dart';
import 'package:servora/services/application_service.dart';
import 'package:servora/widgets/personal_details_form.dart';

void main() {
  setUp(() {
    ApplicationService.instance.setRepository(InMemoryApplicationRepository());
  });

  test('submit persists application with unique reference numbers', () async {
    const details = PersonalDetailsData(
      fullName: 'Asha Rao',
      dateOfBirth: '12/05/1995',
      email: 'asha@example.com',
      phone: '9876543210',
      address: '42 Civic Center Road, Bengaluru',
    );

    final first = await ApplicationService.instance.submit(
      service: CivicService.samples.first,
      details: details,
      username: 'asha_rao',
    );
    final second = await ApplicationService.instance.submit(
      service: CivicService.samples.first,
      details: details,
      username: 'asha_rao',
    );

    expect(first.referenceNumber, startsWith('SRV-'));
    expect(second.referenceNumber, startsWith('SRV-'));
    expect(first.referenceNumber, isNot(second.referenceNumber));
    expect(first.status, 'Submitted');

    final fetched = await ApplicationService.instance.findByReference(
      first.referenceNumber,
    );
    expect(fetched?.fullName, 'Asha Rao');

    final list = await ApplicationService.instance.listForUser('asha_rao');
    expect(list.length, 2);
  });
}
