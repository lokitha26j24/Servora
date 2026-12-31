import 'package:flutter_test/flutter_test.dart';
import 'package:servora/services/auth_service.dart';

void main() {
  setUp(() {
    AuthService.instance.clear();
  });

  test('register creates account and prevents duplicate username/email', () {
    final first = AuthService.instance.register(
      fullName: 'Asha Rao',
      username: 'asha_rao',
      email: 'asha@example.com',
      phone: '9876543210',
      password: 'password123',
      confirmPassword: 'password123',
    );
    expect(first.success, isTrue);

    final dupUsername = AuthService.instance.register(
      fullName: 'Asha Copy',
      username: 'ASHA_RAO',
      email: 'other@example.com',
      phone: '9876543211',
      password: 'password123',
      confirmPassword: 'password123',
    );
    expect(dupUsername.success, isFalse);
    expect(dupUsername.message, 'Username is already registered.');

    final dupEmail = AuthService.instance.register(
      fullName: 'Other User',
      username: 'other_user',
      email: 'ASHA@example.com',
      phone: '9876543211',
      password: 'password123',
      confirmPassword: 'password123',
    );
    expect(dupEmail.success, isFalse);
    expect(dupEmail.message, 'Email is already registered.');
  });

  test('login succeeds with valid credentials and fails otherwise', () {
    AuthService.instance.register(
      fullName: 'Asha Rao',
      username: 'asha_rao',
      email: 'asha@example.com',
      phone: '9876543210',
      password: 'password123',
      confirmPassword: 'password123',
    );

    final badPassword = AuthService.instance.login(
      username: 'asha_rao',
      password: 'wrongpassword',
    );
    expect(badPassword.success, isFalse);

    final ok = AuthService.instance.login(
      username: 'ASHA_RAO',
      password: 'password123',
    );
    expect(ok.success, isTrue);
    expect(AuthService.instance.currentUser?.username, 'asha_rao');
  });
}
