import '../models/user_account.dart';
import '../storage/app_database.dart';

abstract class UserRepository {
  Future<UserAccount?> findByUsername(String username);
  Future<UserAccount?> findByEmail(String email);
  Future<UserAccount> insert(UserAccount user);
  Future<UserAccount> update(UserAccount user);
  Future<void> clear();
}

class SqliteUserRepository implements UserRepository {
  SqliteUserRepository({AppDatabase? database})
      : _database = database ?? AppDatabase.instance;

  final AppDatabase _database;

  @override
  Future<UserAccount?> findByUsername(String username) async {
    final db = await _database.database;
    final rows = await db.query(
      AppDatabase.usersTable,
      where: 'LOWER(username) = ?',
      whereArgs: [username.trim().toLowerCase()],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return UserAccount.fromMap(rows.first);
  }

  @override
  Future<UserAccount?> findByEmail(String email) async {
    final db = await _database.database;
    final rows = await db.query(
      AppDatabase.usersTable,
      where: 'LOWER(email) = ?',
      whereArgs: [email.trim().toLowerCase()],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return UserAccount.fromMap(rows.first);
  }

  @override
  Future<UserAccount> insert(UserAccount user) async {
    final db = await _database.database;
    final id = await db.insert(AppDatabase.usersTable, user.toMap());
    return UserAccount(
      id: id,
      fullName: user.fullName,
      username: user.username,
      email: user.email,
      phone: user.phone,
      passwordHash: user.passwordHash,
      createdAt: user.createdAt,
    );
  }

  @override
  Future<UserAccount> update(UserAccount user) async {
    final db = await _database.database;
    await db.update(
      AppDatabase.usersTable,
      {
        'full_name': user.fullName,
        'email': user.email,
        'phone': user.phone,
      },
      where: 'LOWER(username) = ?',
      whereArgs: [user.username.trim().toLowerCase()],
    );
    return user;
  }

  @override
  Future<void> clear() async {
    final db = await _database.database;
    await db.delete(AppDatabase.usersTable);
  }
}

class InMemoryUserRepository implements UserRepository {
  final List<UserAccount> _users = [];
  int _nextId = 1;

  @override
  Future<UserAccount?> findByUsername(String username) async {
    final normalized = username.trim().toLowerCase();
    for (final user in _users) {
      if (user.username.toLowerCase() == normalized) return user;
    }
    return null;
  }

  @override
  Future<UserAccount?> findByEmail(String email) async {
    final normalized = email.trim().toLowerCase();
    for (final user in _users) {
      if (user.email.toLowerCase() == normalized) return user;
    }
    return null;
  }

  @override
  Future<UserAccount> insert(UserAccount user) async {
    final saved = UserAccount(
      id: _nextId++,
      fullName: user.fullName,
      username: user.username,
      email: user.email,
      phone: user.phone,
      passwordHash: user.passwordHash,
      createdAt: user.createdAt,
    );
    _users.add(saved);
    return saved;
  }

  @override
  Future<UserAccount> update(UserAccount user) async {
    final normalized = user.username.trim().toLowerCase();
    for (var i = 0; i < _users.length; i++) {
      if (_users[i].username.toLowerCase() == normalized) {
        _users[i] = user;
        return user;
      }
    }
    return user;
  }

  @override
  Future<void> clear() async {
    _users.clear();
    _nextId = 1;
  }
}
