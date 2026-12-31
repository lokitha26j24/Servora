class UserAccount {
  const UserAccount({
    this.id,
    required this.fullName,
    required this.username,
    required this.email,
    required this.phone,
    required this.passwordHash,
    required this.createdAt,
  });

  final int? id;
  final String fullName;
  final String username;
  final String email;
  final String phone;
  final String passwordHash;
  final DateTime createdAt;

  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'full_name': fullName,
      'username': username,
      'email': email,
      'phone': phone,
      'password_hash': passwordHash,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory UserAccount.fromMap(Map<String, Object?> map) {
    return UserAccount(
      id: map['id'] as int?,
      fullName: map['full_name'] as String,
      username: map['username'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String,
      passwordHash: map['password_hash'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}
