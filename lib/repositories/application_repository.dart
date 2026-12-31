import '../models/service_application.dart';
import '../storage/app_database.dart';

abstract class ApplicationRepository {
  Future<ServiceApplication> insert(ServiceApplication application);
  Future<ServiceApplication?> findByReference(String referenceNumber);
  Future<List<ServiceApplication>> listByUsername(String username);
  Future<void> clear();
}

class SqliteApplicationRepository implements ApplicationRepository {
  SqliteApplicationRepository({AppDatabase? database})
    : _database = database ?? AppDatabase.instance;

  final AppDatabase _database;

  @override
  Future<ServiceApplication> insert(ServiceApplication application) async {
    final db = await _database.database;
    final id = await db.insert(
      AppDatabase.applicationsTable,
      application.toMap(),
    );
    return ServiceApplication(
      id: id,
      referenceNumber: application.referenceNumber,
      serviceId: application.serviceId,
      serviceTitle: application.serviceTitle,
      username: application.username,
      fullName: application.fullName,
      dateOfBirth: application.dateOfBirth,
      email: application.email,
      phone: application.phone,
      address: application.address,
      status: application.status,
      createdAt: application.createdAt,
    );
  }

  @override
  Future<ServiceApplication?> findByReference(String referenceNumber) async {
    final db = await _database.database;
    final rows = await db.query(
      AppDatabase.applicationsTable,
      where: 'reference_number = ?',
      whereArgs: [referenceNumber.trim().toUpperCase()],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return ServiceApplication.fromMap(rows.first);
  }

  @override
  Future<List<ServiceApplication>> listByUsername(String username) async {
    final db = await _database.database;
    final rows = await db.query(
      AppDatabase.applicationsTable,
      where: 'LOWER(username) = ?',
      whereArgs: [username.trim().toLowerCase()],
      orderBy: 'created_at DESC',
    );
    return rows.map(ServiceApplication.fromMap).toList();
  }

  @override
  Future<void> clear() async {
    final db = await _database.database;
    await db.delete(AppDatabase.applicationsTable);
  }
}

class InMemoryApplicationRepository implements ApplicationRepository {
  final List<ServiceApplication> _items = [];
  int _nextId = 1;

  @override
  Future<ServiceApplication> insert(ServiceApplication application) async {
    final saved = ServiceApplication(
      id: _nextId++,
      referenceNumber: application.referenceNumber,
      serviceId: application.serviceId,
      serviceTitle: application.serviceTitle,
      username: application.username,
      fullName: application.fullName,
      dateOfBirth: application.dateOfBirth,
      email: application.email,
      phone: application.phone,
      address: application.address,
      status: application.status,
      createdAt: application.createdAt,
    );
    _items.add(saved);
    return saved;
  }

  @override
  Future<ServiceApplication?> findByReference(String referenceNumber) async {
    final normalized = referenceNumber.trim().toUpperCase();
    for (final item in _items) {
      if (item.referenceNumber.toUpperCase() == normalized) return item;
    }
    return null;
  }

  @override
  Future<List<ServiceApplication>> listByUsername(String username) async {
    final normalized = username.trim().toLowerCase();
    return _items
        .where((item) => item.username.toLowerCase() == normalized)
        .toList()
        .reversed
        .toList();
  }

  @override
  Future<void> clear() async {
    _items.clear();
    _nextId = 1;
  }
}
