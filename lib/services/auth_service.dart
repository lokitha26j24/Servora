import 'dart:convert';
import 'dart:math';

import '../core/security/password_hasher.dart';
import '../models/user_account.dart';
import '../repositories/user_repository.dart';
import '../storage/session_storage.dart';

class AuthResult {
  const AuthResult._({required this.success, required this.message, this.user});

  const AuthResult.success(UserAccount user, {String message = 'Success'})
    : this._(success: true, message: message, user: user);

  const AuthResult.failure(String message)
    : this._(success: false, message: message);

  final bool success;
  final String message;
  final UserAccount? user;
}

class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  UserRepository _repository = SqliteUserRepository();
  SessionStorage _sessionStorage = SqliteSessionStorage();
  UserAccount? _currentUser;

  UserAccount? get currentUser => _currentUser;

  void setRepository(UserRepository repository) {
    _repository = repository;
    _currentUser = null;
  }

  void setSessionStorage(SessionStorage sessionStorage) {
    _sessionStorage = sessionStorage;
  }

  static String? validateName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter your full name';
    if (trimmed.length < 2) return 'Name must be at least 2 characters';
    return null;
  }

  static String? validateUsername(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter a username';
    if (trimmed.length < 3) return 'Username must be at least 3 characters';
    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(trimmed)) {
      return 'Use only letters, numbers, and underscores';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter your email';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmed)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return 'Please enter your phone number';
    if (digits.length < 10) return 'Enter at least 10 digits';
    return null;
  }

  static String? validatePassword(String? value) {
    final raw = value ?? '';
    if (raw.isEmpty) return 'Please enter a password';
    if (raw.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if ((value ?? '').isEmpty) return 'Please confirm your password';
    if (value != password) return 'Passwords do not match';
    return null;
  }

  String _generateToken() {
    final random = Random.secure();
    final bytes = List<int>.generate(32, (_) => random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  Future<AuthResult> register({
    required String fullName,
    required String username,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    final validationError =
        validateName(fullName) ??
        validateUsername(username) ??
        validateEmail(email) ??
        validatePhone(phone) ??
        validatePassword(password) ??
        validateConfirmPassword(confirmPassword, password);
    if (validationError != null) {
      return AuthResult.failure(validationError);
    }

    final existingUsername = await _repository.findByUsername(username);
    if (existingUsername != null) {
      return const AuthResult.failure('Username is already registered.');
    }

    final existingEmail = await _repository.findByEmail(email);
    if (existingEmail != null) {
      return const AuthResult.failure('Email is already registered.');
    }

    final user = UserAccount(
      fullName: fullName.trim(),
      username: username.trim(),
      email: email.trim(),
      phone: phone.trim(),
      passwordHash: PasswordHasher.hash(password),
      createdAt: DateTime.now().toUtc(),
    );
    final saved = await _repository.insert(user);
    return AuthResult.success(saved, message: 'Account created successfully.');
  }

  Future<AuthResult> login({
    required String username,
    required String password,
  }) async {
    final normalizedUsername = username.trim();
    if (normalizedUsername.isEmpty) {
      return const AuthResult.failure('Please enter your username');
    }
    if (password.isEmpty) {
      return const AuthResult.failure('Please enter your password');
    }

    final user = await _repository.findByUsername(normalizedUsername);
    if (user == null || !PasswordHasher.verify(password, user.passwordHash)) {
      return const AuthResult.failure('Invalid username or password.');
    }

    await _sessionStorage.save(
      SessionRecord(
        token: _generateToken(),
        username: user.username,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    _currentUser = user;
    return AuthResult.success(user, message: 'Login successful.');
  }

  Future<UserAccount?> restoreSession() async {
    final session = await _sessionStorage.read();
    if (session == null || session.token.isEmpty) {
      _currentUser = null;
      return null;
    }

    final user = await _repository.findByUsername(session.username);
    if (user == null) {
      await clearSession();
      return null;
    }

    _currentUser = user;
    return user;
  }

  Future<AuthResult> updateProfile({
    required String fullName,
    required String email,
    required String phone,
  }) async {
    final current = _currentUser;
    if (current == null) {
      return const AuthResult.failure('No active user session.');
    }

    final validationError =
        validateName(fullName) ?? validateEmail(email) ?? validatePhone(phone);
    if (validationError != null) {
      return AuthResult.failure(validationError);
    }

    final normalizedEmail = email.trim().toLowerCase();
    if (normalizedEmail != current.email.toLowerCase()) {
      final existingEmail = await _repository.findByEmail(email);
      if (existingEmail != null &&
          existingEmail.username.toLowerCase() !=
              current.username.toLowerCase()) {
        return const AuthResult.failure('Email is already registered.');
      }
    }

    final updated = UserAccount(
      id: current.id,
      fullName: fullName.trim(),
      username: current.username,
      email: email.trim(),
      phone: phone.trim(),
      passwordHash: current.passwordHash,
      createdAt: current.createdAt,
    );
    await _repository.update(updated);
    _currentUser = updated;
    return AuthResult.success(updated, message: 'Profile updated.');
  }

  Future<void> logout() => clearSession();

  Future<void> clearSession() async {
    await _sessionStorage.clear();
    _currentUser = null;
  }

  Future<void> clear() async {
    await _sessionStorage.clear();
    await _repository.clear();
    _currentUser = null;
  }
}
