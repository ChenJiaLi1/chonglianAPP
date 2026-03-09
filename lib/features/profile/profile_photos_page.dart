import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'profile_data.dart';

/// 我的动态/相册
class ProfilePhotosPage extends StatefulWidget {
  const ProfilePhotosPage({super.key});

  @override
  State<ProfilePhotosPage> createState() => _ProfilePhotosPageState();
}

class _ProfilePhotosPageState extends State<ProfilePhotosPage> {
  late List<String> _photos;
  String? _selectedPhoto;

  @override
  void initState() {
    super.initState();
    _photos = List.from(defaultProfile.photos);
  }

  void _addPhoto() {
    setState(() {
      _photos.insert(0, 'https://picsum.photos/seed/${DateTime.now().millisecondsSinceEpoch}/400/600');
    });
  }

  void _deletePhoto(String url) {
    setState(() {
      _photos.remove(url);
      if (_selectedPhoto == url) _selectedPhoto = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: const Text('我的动态', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: AppColors.primary),
            onPressed: _addPhoto,
          ),
        ],
      ),
      body: Stack(
        children: [
          _photos.isEmpty
              ? _buildEmpty()
              : Padding(
                  padding: const EdgeInsets.all(12),
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 1,
                    ),
                    itemCount: _photos.length,
                    itemBuilder: (context, i) {
                      final url = _photos[i];
                      return GestureDetector(
                        onTap: () => setState(() => _selectedPhoto = url),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: CachedNetworkImage(
                            imageUrl: url,
                            fit: BoxFit.cover,
                            errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200, child: const Icon(Icons.image_not_supported)),
                          ),
                        ),
                      );
                    },
                  ),
                ),
          if (_selectedPhoto != null) _buildPhotoOverlay(),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.photo_library_outlined, size: 80, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text('还没有动态，记录一下生活吧', style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _addPhoto,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
            ),
            child: const Text('添加照片'),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoOverlay() {
    return Material(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            onTap: () => setState(() => _selectedPhoto = null),
            child: Center(
              child: InteractiveViewer(
                child: CachedNetworkImage(
                  imageUrl: _selectedPhoto!,
                  fit: BoxFit.contain,
                  errorWidget: (_, __, ___) => const Icon(Icons.error, color: Colors.white, size: 48),
                ),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            right: 16,
            child: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.3), shape: BoxShape.circle),
                child: const Icon(Icons.close, color: Colors.white),
              ),
              onPressed: () => setState(() => _selectedPhoto = null),
            ),
          ),
          Positioned(
            bottom: 32 + MediaQuery.of(context).padding.bottom,
            left: 0,
            right: 0,
            child: Center(
              child: TextButton.icon(
                onPressed: () {
                  _deletePhoto(_selectedPhoto!);
                  setState(() => _selectedPhoto = null);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('已删除')));
                },
                icon: const Icon(Icons.delete_outline, color: Colors.white, size: 20),
                label: const Text('删除', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.red.withValues(alpha: 0.8),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

