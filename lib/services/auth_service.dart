import '../models/user_account.dart';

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

  final List<UserAccount> _users = [];
  UserAccount? _currentUser;

  UserAccount? get currentUser => _currentUser;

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

  AuthResult register({
    required String fullName,
    required String username,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) {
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

    final normalizedUsername = username.trim().toLowerCase();
    final normalizedEmail = email.trim().toLowerCase();

    final usernameExists = _users.any(
      (u) => u.username.toLowerCase() == normalizedUsername,
    );
    if (usernameExists) {
      return const AuthResult.failure('Username is already registered.');
    }

    final emailExists = _users.any(
      (u) => u.email.toLowerCase() == normalizedEmail,
    );
    if (emailExists) {
      return const AuthResult.failure('Email is already registered.');
    }

    final user = UserAccount(
      fullName: fullName.trim(),
      username: username.trim(),
      email: email.trim(),
      phone: phone.trim(),
      password: password,
    );
    _users.add(user);
    return AuthResult.success(user, message: 'Account created successfully.');
  }

  AuthResult login({required String username, required String password}) {
    final normalizedUsername = username.trim().toLowerCase();
    if (normalizedUsername.isEmpty) {
      return const AuthResult.failure('Please enter your username');
    }
    if (password.isEmpty) {
      return const AuthResult.failure('Please enter your password');
    }

    for (final user in _users) {
      if (user.username.toLowerCase() == normalizedUsername &&
          user.password == password) {
        _currentUser = user;
        return AuthResult.success(user, message: 'Login successful.');
      }
    }

    return const AuthResult.failure('Invalid username or password.');
  }

  void logout() {
    _currentUser = null;
  }

  void clear() {
    _users.clear();
    _currentUser = null;
  }
}
