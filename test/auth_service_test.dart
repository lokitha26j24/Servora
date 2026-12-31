import 'package:flutter_test/flutter_test.dart';
import 'package:servora/core/security/password_hasher.dart';
import 'package:servora/repositories/user_repository.dart';
import 'package:servora/services/auth_service.dart';
import 'package:servora/storage/session_storage.dart';

void main() {
  late InMemoryUserRepository userRepo;
  late InMemorySessionStorage sessionStorage;

  setUp(() {
    userRepo = InMemoryUserRepository();
    sessionStorage = InMemorySessionStorage();
    AuthService.instance.setRepository(userRepo);
    AuthService.instance.setSessionStorage(sessionStorage);
  });

  test('PasswordHasher hashes with salt and verifies securely', () {
    final hash1 = PasswordHasher.hash('secure123');
    final hash2 = PasswordHasher.hash('secure123');

    expect(hash1, isNot('secure123'));
    expect(hash1, isNot(hash2));
    expect(PasswordHasher.verify('secure123', hash1), isTrue);
    expect(PasswordHasher.verify('wrongpass', hash1), isFalse);
  });

  test(
    'register hashes password and prevents duplicate username/email',
    () async {
      final first = await AuthService.instance.register(
        fullName: 'Asha Rao',
        username: 'asha_rao',
        email: 'asha@example.com',
        phone: '9876543210',
        password: 'password123',
        confirmPassword: 'password123',
      );
      expect(first.success, isTrue);
      expect(first.user?.passwordHash, isNot('password123'));

      final dupUsername = await AuthService.instance.register(
        fullName: 'Asha Copy',
        username: 'ASHA_RAO',
        email: 'other@example.com',
        phone: '9876543211',
        password: 'password123',
        confirmPassword: 'password123',
      );
      expect(dupUsername.success, isFalse);
      expect(dupUsername.message, 'Username is already registered.');

      final dupEmail = await AuthService.instance.register(
        fullName: 'Other User',
        username: 'other_user',
        email: 'ASHA@example.com',
        phone: '9876543211',
        password: 'password123',
        confirmPassword: 'password123',
      );
      expect(dupEmail.success, isFalse);
      expect(dupEmail.message, 'Email is already registered.');
    },
  );

  test('login creates session, restores it, and logout clears it', () async {
    await AuthService.instance.register(
      fullName: 'Asha Rao',
      username: 'asha_rao',
      email: 'asha@example.com',
      phone: '9876543210',
      password: 'password123',
      confirmPassword: 'password123',
    );

    final ok = await AuthService.instance.login(
      username: 'ASHA_RAO',
      password: 'password123',
    );
    expect(ok.success, isTrue);
    expect(await sessionStorage.read(), isNotNull);

    AuthService.instance.setRepository(userRepo);
    final restored = await AuthService.instance.restoreSession();
    expect(restored?.username, 'asha_rao');

    await AuthService.instance.logout();
    expect(AuthService.instance.currentUser, isNull);
    expect(await sessionStorage.read(), isNull);
  });

  test('restoreSession clears stale session when user is missing', () async {
    await sessionStorage.save(
      SessionRecord(
        token: 'stale-token',
        username: 'ghost_user',
        createdAt: DateTime.now().toUtc(),
      ),
    );

    final restored = await AuthService.instance.restoreSession();
    expect(restored, isNull);
    expect(await sessionStorage.read(), isNull);
  });
}
