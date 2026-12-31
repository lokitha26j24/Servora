import 'package:sqflite/sqflite.dart';

import 'app_database.dart';

class SessionRecord {
  const SessionRecord({
    required this.token,
    required this.username,
    required this.createdAt,
  });

  final String token;
  final String username;
  final DateTime createdAt;

  Map<String, Object?> toMap() {
    return {
      'id': 1,
      'token': token,
      'username': username,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory SessionRecord.fromMap(Map<String, Object?> map) {
    return SessionRecord(
      token: map['token'] as String,
      username: map['username'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}

abstract class SessionStorage {
  Future<void> save(SessionRecord session);
  Future<SessionRecord?> read();
  Future<void> clear();
}

class SqliteSessionStorage implements SessionStorage {
  SqliteSessionStorage({AppDatabase? database})
    : _database = database ?? AppDatabase.instance;

  final AppDatabase _database;

  @override
  Future<void> save(SessionRecord session) async {
    final db = await _database.database;
    await db.insert(
      AppDatabase.sessionsTable,
      session.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<SessionRecord?> read() async {
    final db = await _database.database;
    final rows = await db.query(
      AppDatabase.sessionsTable,
      where: 'id = 1',
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return SessionRecord.fromMap(rows.first);
  }

  @override
  Future<void> clear() async {
    final db = await _database.database;
    await db.delete(AppDatabase.sessionsTable);
  }
}

class InMemorySessionStorage implements SessionStorage {
  SessionRecord? _session;

  @override
  Future<void> save(SessionRecord session) async {
    _session = session;
  }

  @override
  Future<SessionRecord?> read() async => _session;

  @override
  Future<void> clear() async {
    _session = null;
  }
}
