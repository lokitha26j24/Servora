import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../models/community_post.dart';

class CommunityPostCard extends StatelessWidget {
  const CommunityPostCard({super.key, required this.post, this.onTap});

  final CommunityPost post;
  final VoidCallback? onTap;

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: colorScheme.primary.withValues(
                      alpha: 0.12,
                    ),
                    child: Text(
                      _initials(post.authorName),
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(post.authorName, style: textTheme.titleMedium),
                        Text(
                          '${post.authorRole} • ${post.postedAtLabel}',
                          style: textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      post.category,
                      style: textTheme.labelMedium?.copyWith(
                        color: AppColors.secondary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(post.title, style: textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(post.body, style: textTheme.bodyMedium),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.thumb_up_outlined, size: 16),
                  const SizedBox(width: 4),
                  Text('${post.helpfulCount}', style: textTheme.labelMedium),
                  const SizedBox(width: 16),
                  const Icon(Icons.chat_bubble_outline_rounded, size: 16),
                  const SizedBox(width: 4),
                  Text('${post.replyCount}', style: textTheme.labelMedium),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
