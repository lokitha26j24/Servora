import 'package:flutter/material.dart';

import '../models/community_post.dart';
import '../repositories/community_post_repository.dart';
import '../services/auth_service.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key, this.repository});

  final CommunityPostRepository? repository;

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedCategory = 'Identity';

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String? _validateTitle(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter a post title';
    if (trimmed.length < 5) return 'Title must be at least 5 characters';
    return null;
  }

  String? _validateDescription(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter a description';
    if (trimmed.length < 10) {
      return 'Description must be at least 10 characters';
    }
    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = widget.repository ?? SqliteCommunityPostRepository();
    final user = AuthService.instance.currentUser;
    final post = CommunityPost(
      id: 'post-${DateTime.now().microsecondsSinceEpoch}',
      title: _titleController.text.trim(),
      body: _descriptionController.text.trim(),
      authorName: user?.fullName ?? 'Guest Citizen',
      authorRole: user != null ? 'Verified Citizen' : 'Guest',
      category: _selectedCategory,
      postedAtLabel: 'Just now',
      replyCount: 0,
      helpfulCount: 0,
    );
    await repo.insert(post);
    if (!mounted) return;
    Navigator.of(context).pop(post);
  }

  @override
  Widget build(BuildContext context) {
    final categories = CommunityPost.categories
        .where((c) => c != 'All')
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('New Discussion')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    prefixIcon: Icon(Icons.title_rounded),
                  ),
                  textInputAction: TextInputAction.next,
                  validator: _validateTitle,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _selectedCategory,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    prefixIcon: Icon(Icons.category_outlined),
                  ),
                  items: [
                    for (final category in categories)
                      DropdownMenuItem(value: category, child: Text(category)),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedCategory = value);
                    }
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    alignLabelWithHint: true,
                    prefixIcon: Icon(Icons.notes_rounded),
                  ),
                  maxLines: 5,
                  textInputAction: TextInputAction.done,
                  validator: _validateDescription,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Publish Post'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
