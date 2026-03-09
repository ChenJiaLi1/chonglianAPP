import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'discovery_data.dart';

/// 发现页：内容流（网格 / 沉浸式）
class DiscoveryPage extends StatefulWidget {
  const DiscoveryPage({super.key});

  @override
  State<DiscoveryPage> createState() => _DiscoveryPageState();
}

class _DiscoveryPageState extends State<DiscoveryPage> {
  String _searchQuery = '';
  String _selectedFilter = '推荐';
  bool _isGridMode = true;
  bool _isFabOpen = false;
  bool _showImmersiveSearch = false;
  final _immersiveSearchController = TextEditingController();

  static const _filters = ['推荐', '附近', '最新', '最热'];

  @override
  void dispose() {
    _immersiveSearchController.dispose();
    super.dispose();
  }

  List<FeedItem> get _filteredFeed {
    var data = List<FeedItem>.from(allFeedItems);
    if (_searchQuery.isNotEmpty) {
      data = data.where((i) => i.title.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }
    switch (_selectedFilter) {
      case '附近':
        data.sort((a, b) => a.distance.compareTo(b.distance));
        break;
      case '最新':
        data.sort((a, b) => b.timestamp.compareTo(a.timestamp));
        break;
      case '最热':
        data.sort((a, b) => b.likes.compareTo(a.likes));
        break;
      default:
        break;
    }
    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isGridMode ? AppColors.background : Colors.black,
      body: SafeArea(
        top: _isGridMode,
        child: Stack(
          children: [
            Column(
              children: [
                if (_isGridMode) _buildGridHeader() else _buildImmersiveHeader(),
                Expanded(
                  child: _filteredFeed.isEmpty
                      ? _buildEmptyState()
                      : _isGridMode
                          ? _buildGridView()
                          : _buildImmersiveView(),
                ),
              ],
            ),
            if (_isGridMode) _buildFab(),
          ],
        ),
      ),
    );
  }

  Widget _buildGridHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: InputDecoration(
                    hintText: '搜索话题、宠物...',
                    prefixIcon: const Icon(Icons.search, size: 20, color: AppColors.textSecondary),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(999),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () => setState(() => _isGridMode = false),
                icon: const Icon(Icons.view_column),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.grey.shade100,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _filters.map((f) {
              final selected = _selectedFilter == f;
              return GestureDetector(
                onTap: () => setState(() => _selectedFilter = f),
                child: Column(
                  children: [
                    Text(
                      f,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: selected ? AppColors.primary : AppColors.textSecondary,
                      ),
                    ),
                    if (selected)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        width: 16,
                        height: 3,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildImmersiveHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent],
        ),
      ),
      child: _showImmersiveSearch
          ? Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _immersiveSearchController,
                    autofocus: true,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    decoration: InputDecoration(
                      hintText: '搜索话题、宠物...',
                      hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
                      prefixIcon: Icon(Icons.search, size: 22, color: Colors.white.withValues(alpha: 0.9)),
                      filled: true,
                      fillColor: Colors.white.withValues(alpha: 0.2),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                    onChanged: (v) => setState(() => _searchQuery = v),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _showImmersiveSearch = false;
                      _immersiveSearchController.clear();
                      _searchQuery = '';
                    });
                  },
                  icon: const Icon(Icons.close, color: Colors.white),
                ),
              ],
            )
          : Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => setState(() {
              _showImmersiveSearch = true;
              _immersiveSearchController.text = _searchQuery;
            }),
            icon: const Icon(Icons.search, color: Colors.white),
          ),
          Row(
            children: _filters.map((f) {
              final selected = _selectedFilter == f;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedFilter = f),
                  child: Text(
                    f,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                      color: selected ? Colors.white : Colors.white70,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          IconButton(
            onPressed: () => setState(() => _isGridMode = true),
            icon: const Icon(Icons.grid_view, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildGridView() {
    return ListView(
      padding: const EdgeInsets.all(8),
      children: [
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _filteredFeed.map((item) {
            final width = (MediaQuery.of(context).size.width - 32) / 2;
            final height = width * item.heightRatio;
            return SizedBox(
              width: width,
              child: GestureDetector(
                onTap: () => context.push('/app/discovery/${item.id}'),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppRadius.medium),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2)),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: height,
                        width: double.infinity,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            _feedImage(item.image, item.localImagePath),
                            if (item.isVideo)
                              Positioned(
                                top: 8,
                                right: 8,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.3),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.videocam, size: 12, color: Colors.white),
                                ),
                              ),
                            if (_selectedFilter == '附近')
                              Positioned(
                                bottom: 8,
                                left: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.4),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.location_on, size: 12, color: Colors.white),
                                      const SizedBox(width: 4),
                                      Text('${item.distance}km', style: const TextStyle(color: Colors.white, fontSize: 10)),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                CircleAvatar(radius: 10, backgroundImage: CachedNetworkImageProvider(item.userAvatar)),
                                const SizedBox(width: 6),
                                Text(item.userName, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                                const Spacer(),
                                Icon(Icons.favorite_border, size: 14, color: AppColors.textSecondary),
                                const SizedBox(width: 2),
                                Text('${item.likes}', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 80),
      ],
    );
  }

  Widget _buildImmersiveView() {
    return PageView.builder(
      itemCount: _filteredFeed.length,
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        final item = _filteredFeed[index];
        return _ImmersiveFeedItem(
          item: item,
          onTap: () => context.push('/app/discovery/${item.id}'),
          buildActionBtn: _buildActionBtn,
          feedImage: _feedImage(item.image, item.localImagePath),
        );
      },
    );
  }

  Widget _buildActionBtn(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 32, color: Colors.white),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search, size: 48, color: AppColors.textSecondary.withValues(alpha: 0.3)),
          const SizedBox(height: 16),
          Text('没有找到相关内容', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () => setState(() {
              _searchQuery = '';
              _selectedFilter = '推荐';
            }),
            child: const Text('查看全部', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }

  Widget _buildFab() {
    return Positioned(
      right: 24,
      bottom: 24,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (_isFabOpen) ...[
            _buildFabItem(Icons.videocam, Colors.blue, () => context.push('/app/post/create')),
            const SizedBox(height: 12),
            _buildFabItem(Icons.image, Colors.green, () => context.push('/app/post/create')),
            const SizedBox(height: 12),
          ],
          GestureDetector(
            onTap: () => setState(() => _isFabOpen = !_isFabOpen),
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 4))],
              ),
              child: Icon(Icons.add, size: 28, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFabItem(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle, boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 8, offset: const Offset(0, 2)),
        ]),
        child: Icon(icon, size: 24, color: Colors.white),
      ),
    );
  }

  Widget _feedImage(String imageUrl, String? localPath) {
    final path = localPath ?? imageUrl;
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

/// 沉浸式单条 - 含旋转唱片动画
class _ImmersiveFeedItem extends StatefulWidget {
  const _ImmersiveFeedItem({
    required this.item,
    required this.onTap,
    required this.buildActionBtn,
    required this.feedImage,
  });

  final FeedItem item;
  final VoidCallback onTap;
  final Widget Function(IconData icon, String label) buildActionBtn;
  final Widget feedImage;

  @override
  State<_ImmersiveFeedItem> createState() => _ImmersiveFeedItemState();
}

class _ImmersiveFeedItemState extends State<_ImmersiveFeedItem> with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return GestureDetector(
      onTap: widget.onTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          widget.feedImage,
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withValues(alpha: 0.8)],
                stops: const [0.3, 1.0],
              ),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 100,
            child: Column(
              children: [
                Column(
                  children: [
                    RotationTransition(
                      turns: _rotationController,
                      child: CircleAvatar(radius: 24, backgroundImage: CachedNetworkImageProvider(item.userAvatar)),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                      child: const Icon(Icons.add, size: 12, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                widget.buildActionBtn(Icons.favorite_border, '${item.likes}'),
                const SizedBox(height: 16),
                widget.buildActionBtn(Icons.chat_bubble_outline, '${item.comments}'),
                const SizedBox(height: 16),
                widget.buildActionBtn(Icons.share, '${item.shares}'),
              ],
            ),
          ),
          Positioned(
            left: 16,
            right: 80,
            bottom: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('@${item.userName}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(item.title, style: const TextStyle(color: Colors.white, fontSize: 14)),
                const SizedBox(height: 8),
                Wrap(spacing: 8, children: item.tags.map((t) => Text(t, style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 14, fontWeight: FontWeight.w500))).toList()),
                const SizedBox(height: 8),
                Row(
                  children: [
                    RotationTransition(
                      turns: _rotationController,
                      child: Icon(Icons.music_note, size: 16, color: Colors.white.withValues(alpha: 0.9)),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(width: 160, child: Text(item.music, style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 12), overflow: TextOverflow.ellipsis)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
