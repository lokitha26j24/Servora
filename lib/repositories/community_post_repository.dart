import '../models/community_post.dart';
import '../storage/app_database.dart';

abstract class CommunityPostRepository {
  Future<List<CommunityPost>> listAll();
  Future<void> insert(CommunityPost post);
  Future<void> clear();
}

class SqliteCommunityPostRepository implements CommunityPostRepository {
  SqliteCommunityPostRepository({AppDatabase? database})
    : _database = database ?? AppDatabase.instance;

  final AppDatabase _database;

  @override
  Future<List<CommunityPost>> listAll() async {
    final db = await _database.database;
    final rows = await db.query(AppDatabase.communityPostsTable);
    return rows.map(CommunityPost.fromMap).toList().reversed.toList();
  }

  @override
  Future<void> insert(CommunityPost post) async {
    final db = await _database.database;
    await db.insert(AppDatabase.communityPostsTable, post.toMap());
  }

  @override
  Future<void> clear() async {
    final db = await _database.database;
    await db.delete(AppDatabase.communityPostsTable);
  }
}

class InMemoryCommunityPostRepository implements CommunityPostRepository {
  final List<CommunityPost> _posts = [];

  @override
  Future<List<CommunityPost>> listAll() async => _posts.reversed.toList();

  @override
  Future<void> insert(CommunityPost post) async {
    _posts.add(post);
  }

  @override
  Future<void> clear() async {
    _posts.clear();
  }
}
