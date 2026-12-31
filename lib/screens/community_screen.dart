import 'package:flutter/material.dart';

import '../models/community_post.dart';
import '../repositories/community_post_repository.dart';
import '../widgets/community_post_card.dart';
import 'create_post_screen.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key, this.repository});

  final CommunityPostRepository? repository;

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  String _selectedCategory = 'All';
  List<CommunityPost> _userPosts = [];

  @override
  void initState() {
    super.initState();
    _loadPosts();
  }

  Future<void> _loadPosts() async {
    final repo = widget.repository;
    if (repo == null) return;
    final loaded = await repo.listAll();
    if (!mounted) return;
    setState(() => _userPosts = loaded);
  }

  Future<void> _openCreatePost() async {
    final created = await Navigator.of(context).push<CommunityPost>(
      MaterialPageRoute<CommunityPost>(
        builder: (_) => CreatePostScreen(repository: widget.repository),
      ),
    );
    if (created != null && mounted) {
      setState(() => _userPosts = [created, ..._userPosts]);
    }
  }

  List<CommunityPost> get _filteredPosts {
    final allPosts = [..._userPosts, ...CommunityPost.samples];
    if (_selectedCategory == 'All') return allPosts;
    return allPosts
        .where((post) => post.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final posts = _filteredPosts;

    return Scaffold(
      appBar: AppBar(title: const Text('Community')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCreatePost,
        icon: const Icon(Icons.edit_outlined),
        label: const Text('New Post'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: CommunityPost.categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = CommunityPost.categories[index];
                  return ChoiceChip(
                    label: Text(category),
                    selected: _selectedCategory == category,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = category),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            for (final post in posts) ...[
              CommunityPostCard(
                post: post,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Opening "${post.title}"')),
                  );
                },
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}
