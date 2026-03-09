import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../discovery/discovery_data.dart';
import '../profile/profile_data.dart';
import '../../core/widgets/toast.dart';

/// 发布动态页 - 按设计 11.15 完整实现
class PostCreatePage extends StatefulWidget {
  const PostCreatePage({super.key});

  @override
  State<PostCreatePage> createState() => _PostCreatePageState();
}

class _PostCreatePageState extends State<PostCreatePage> {
  final _textController = TextEditingController();
  final _topicController = TextEditingController();
  final List<String> _imagePaths = [];
  String _location = '';
  final List<String> _topics = [];
  bool _isPublishing = false;

  static const _maxImages = 9;

  @override
  void dispose() {
    _textController.dispose();
    _topicController.dispose();
    super.dispose();
  }

  bool get _canPublish {
    final hasText = _textController.text.trim().isNotEmpty;
    final hasImages = _imagePaths.isNotEmpty;
    return hasText || hasImages;
  }

  Future<void> _pickImages() async {
    if (_imagePaths.length >= _maxImages) return;
    try {
      final picker = ImagePicker();
      final picked = await picker.pickMultiImage();
      if (picked.isEmpty) return;
      setState(() {
        for (final x in picked) {
          if (_imagePaths.length >= _maxImages) break;
          if (x.path.isNotEmpty) _imagePaths.add(x.path);
        }
      });
    } catch (e) {
      showToast('选择图片失败', ToastType.error);
    }
  }

  void _removeImage(int index) {
    setState(() => _imagePaths.removeAt(index));
  }

  void _addTopic() {
    final t = _topicController.text.trim();
    if (t.isEmpty) return;
    final tag = t.startsWith('#') ? t : '#$t';
    if (!_topics.contains(tag)) {
      setState(() {
        _topics.add(tag);
        _topicController.clear();
      });
    }
  }

  void _removeTopic(String tag) {
    setState(() => _topics.remove(tag));
  }

  Future<void> _publish() async {
    if (!_canPublish || _isPublishing) return;
    setState(() => _isPublishing = true);

    final text = _textController.text.trim();
    final content = text.isEmpty ? '分享新鲜事' : text;

    final imageUrl = _imagePaths.isNotEmpty
        ? _imagePaths.first
        : 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=800&q=80';

    final newPost = FeedItem(
      id: nextFeedId,
      title: content,
      image: imageUrl,
      likes: 0,
      comments: 0,
      shares: 0,
      userName: defaultProfile.name,
      userAvatar: defaultProfile.avatar,
      tags: List.from(_topics),
      distance: 0,
      timestamp: DateTime.now().millisecondsSinceEpoch,
      music: 'Original Audio',
      isVideo: false,
      heightRatio: 1.0,
      localImagePath: _imagePaths.isNotEmpty ? _imagePaths.first : null,
    );

    addUserFeedItem(newPost);
    setState(() => _isPublishing = false);
    showToast('发布成功', ToastType.success);
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: const Text('发布动态', style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w600)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _canPublish && !_isPublishing ? _publish : null,
            child: Text(
              '发布',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: _canPublish ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _textController,
              onChanged: (_) => setState(() {}),
              maxLines: 6,
              minLines: 3,
              decoration: const InputDecoration(
                hintText: '分享你的新鲜事...',
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                isDense: true,
              ),
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 16),
            // 图片网格 3 列，最多 9 张
            LayoutBuilder(
              builder: (context, constraints) {
                const crossAxisCount = 3;
                const spacing = 8.0;
                final width = (constraints.maxWidth - spacing * (crossAxisCount - 1)) / crossAxisCount;
                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    ..._imagePaths.asMap().entries.map((e) {
                      return SizedBox(
                        width: width,
                        height: width,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(AppRadius.small),
                              child: _buildImage(e.value),
                            ),
                            Positioned(
                              top: 4,
                              right: 4,
                              child: GestureDetector(
                                onTap: () => _removeImage(e.key),
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                                  child: const Icon(Icons.close, size: 16, color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    if (_imagePaths.length < _maxImages)
                      GestureDetector(
                        onTap: _pickImages,
                        child: Container(
                          width: width,
                          height: width,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(AppRadius.small),
                            border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_photo_alternate_outlined, size: 32, color: AppColors.textSecondary.withValues(alpha: 0.8)),
                              const SizedBox(height: 4),
                              Text('添加图片', style: TextStyle(fontSize: 12, color: AppColors.textSecondary.withValues(alpha: 0.8))),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 8),
            Text('最多上传 $_maxImages 张照片', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            const SizedBox(height: 24),
            // 工具栏：添加位置、话题
            Row(
              children: [
                _toolbarBtn(Icons.location_on_outlined, '添加位置', () {
                  setState(() => _location = _location.isEmpty ? '上海' : '');
                }),
                const SizedBox(width: 16),
                _toolbarBtn(Icons.tag, '话题', () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('添加话题'),
                      content: TextField(
                        controller: _topicController,
                        decoration: const InputDecoration(hintText: '输入 #话题'),
                        onSubmitted: (_) {
                          _addTopic();
                          Navigator.of(ctx).pop();
                        },
                      ),
                      actions: [
                        TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('取消')),
                        TextButton(
                          onPressed: () {
                            _addTopic();
                            Navigator.of(ctx).pop();
                          },
                          child: const Text('添加'),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
            if (_location.isNotEmpty) ...[
              const SizedBox(height: 8),
              Chip(
                label: Text(_location),
                deleteIcon: const Icon(Icons.close, size: 16),
                onDeleted: () => setState(() => _location = ''),
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
              ),
            ],
            if (_topics.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _topics.map((t) {
                  return Chip(
                    label: Text(t, style: TextStyle(color: AppColors.primary)),
                    deleteIcon: const Icon(Icons.close, size: 14),
                    onDeleted: () => _removeTopic(t),
                    backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildImage(String path) {
    if (path.startsWith('http')) {
      return Image.network(path, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _placeholder());
    }
    final file = File(path);
    if (file.existsSync()) {
      return Image.file(file, fit: BoxFit.cover);
    }
    return _placeholder();
  }

  Widget _placeholder() {
    return Container(color: Colors.grey.shade300, child: const Icon(Icons.image, size: 48));
  }

  Widget _toolbarBtn(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(fontSize: 14, color: AppColors.primary)),
          ],
        ),
      ),
    );
  }
}
