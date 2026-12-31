import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

class PasswordHasher {
  const PasswordHasher._();

  static const int _saltLength = 16;
  static const int _iterations = 10000;

  static String hash(String password, {String? salt}) {
    final effectiveSalt = salt ?? _generateSalt();
    List<int> digest = utf8.encode('$effectiveSalt:$password');
    for (var i = 0; i < _iterations; i++) {
      digest = sha256.convert(digest).bytes;
    }
    return '$_iterations\$$effectiveSalt\$${base64UrlEncode(digest)}';
  }

  static bool verify(String password, String storedHash) {
    final parts = storedHash.split('\$');
    if (parts.length != 3) return false;
    final iterations = int.tryParse(parts[0]);
    if (iterations == null || iterations <= 0) return false;
    final salt = parts[1];
    final expected = parts[2];

    List<int> digest = utf8.encode('$salt:$password');
    for (var i = 0; i < iterations; i++) {
      digest = sha256.convert(digest).bytes;
    }
    return _constantTimeEquals(base64UrlEncode(digest), expected);
  }

  static String _generateSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(_saltLength, (_) => random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}
