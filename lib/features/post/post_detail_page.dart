import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../discovery/discovery_data.dart';

/// 帖子详情页
class PostDetailPage extends StatelessWidget {
  const PostDetailPage({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final list = allFeedItems.where((e) => e.id.toString() == id).toList();
    final item = list.isNotEmpty ? list.first : allFeedItems.first;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('帖子详情', style: TextStyle(color: AppColors.textPrimary, fontSize: 18)),
        actions: [
          IconButton(icon: const Icon(Icons.share), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.width,
              child: _buildPostImage(item),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundImage: CachedNetworkImageProvider(item.userAvatar),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.userName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                            Text('@${item.userName}', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          side: const BorderSide(color: AppColors.primary),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
                        ),
                        child: const Text('关注'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(item.title, style: const TextStyle(fontSize: 15, height: 1.5)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: item.tags.map((t) => Text(t, style: TextStyle(color: AppColors.primary, fontSize: 14, fontWeight: FontWeight.w500))).toList(),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.favorite_border, size: 20, color: AppColors.textSecondary),
                      const SizedBox(width: 6),
                      Text('${item.likes}', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                      const SizedBox(width: 24),
                      Icon(Icons.chat_bubble_outline, size: 20, color: AppColors.textSecondary),
                      const SizedBox(width: 6),
                      Text('${item.comments}', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                      const SizedBox(width: 24),
                      Icon(Icons.share, size: 20, color: AppColors.textSecondary),
                      const SizedBox(width: 6),
                      Text('${item.shares}', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostImage(FeedItem item) {
    final path = item.localImagePath ?? item.image;
    if (path.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: path,
        fit: BoxFit.cover,
        errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200),
      );
    }
    final file = File(path);
    if (file.existsSync()) {
      return Image.file(file, fit: BoxFit.cover);
    }
    return Container(color: Colors.grey.shade200);
  }
}
