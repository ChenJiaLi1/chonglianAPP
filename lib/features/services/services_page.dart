import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'services_data.dart';

/// 服务页：附近服务 / 精选商城
class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  bool _isServiceTab = true;
  String _searchQuery = '';
  int? _selectedCategory;
  String _sortBy = 'recommended';
  bool _isFilterOpen = false;

  List<ServiceItem> get _filteredServices {
    var list = List<ServiceItem>.from(services);
    if (_searchQuery.isNotEmpty) {
      list = list.where((s) => s.name.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }
    if (_selectedCategory != null) {
      list = list.where((s) => s.categoryId == _selectedCategory).toList();
    }
    if (_sortBy == 'rating') list.sort((a, b) => b.rating.compareTo(a.rating));
    if (_sortBy == 'distance') list.sort((a, b) => _parseDist(a.distance).compareTo(_parseDist(b.distance)));
    return list;
  }

  List<ProductItem> get _filteredProducts {
    var list = List<ProductItem>.from(products);
    if (_searchQuery.isNotEmpty) {
      list = list.where((p) => p.name.toLowerCase().contains(_searchQuery.toLowerCase()) || p.tags.any((t) => t.toLowerCase().contains(_searchQuery.toLowerCase()))).toList();
    }
    if (_selectedCategory != null) {
      list = list.where((p) => p.categoryId == _selectedCategory).toList();
    }
    if (_sortBy == 'sales') list.sort((a, b) => b.sales.compareTo(a.sales));
    if (_sortBy == 'price_asc') list.sort((a, b) => a.price.compareTo(b.price));
    if (_sortBy == 'price_desc') list.sort((a, b) => b.price.compareTo(a.price));
    return list;
  }

  double _parseDist(String s) {
    if (s.contains('km')) return double.tryParse(s.replaceAll('km', '')) ?? 0;
    if (s.contains('m')) return (double.tryParse(s.replaceAll('m', '')) ?? 0) / 1000;
    return 0;
  }

  String get _sortLabel {
    if (_isServiceTab) {
      switch (_sortBy) {
        case 'rating': return '评分最高';
        case 'distance': return '距离最近';
        default: return '综合推荐';
      }
    } else {
      switch (_sortBy) {
        case 'sales': return '销量优先';
        case 'price_asc': return '价格低到高';
        case 'price_desc': return '价格高到低';
        default: return '综合推荐';
      }
    }
  }

  List<Map<String, String>> get _sortOptions {
    if (_isServiceTab) {
      return [{'id': 'recommended', 'label': '综合推荐'}, {'id': 'rating', 'label': '评分最高'}, {'id': 'distance', 'label': '距离最近'}];
    } else {
      return [{'id': 'recommended', 'label': '综合推荐'}, {'id': 'sales', 'label': '销量优先'}, {'id': 'price_asc', 'label': '价格低到高'}, {'id': 'price_desc', 'label': '价格高到低'}];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBanner(),
                        _buildFilterBar(),
                        _buildContent(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (_isFilterOpen) _buildFilterModal(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: _isServiceTab ? '搜索服务' : '搜索商品',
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
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(999)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _tabBtn('附近服务', true),
                _tabBtn('精选商城', false),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => context.push('/app/cart'),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Center(child: Icon(Icons.shopping_bag_outlined, size: 22)),
                  Positioned(top: 0, right: 0, child: Container(width: 10, height: 10, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabBtn(String label, bool isService) {
    final active = _isServiceTab == isService;
    return GestureDetector(
      onTap: () => setState(() {
        _isServiceTab = isService;
        _selectedCategory = null;
        _sortBy = 'recommended';
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
          boxShadow: active ? [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 4)] : null,
        ),
        child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: active ? AppColors.primary : AppColors.textSecondary)),
      ),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Container(
        height: 128,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _isServiceTab ? [AppColors.primary, AppColors.primaryLight] : [const Color(0xFF8C42FF), const Color(0xFFB07CFF)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(AppRadius.medium),
          boxShadow: [BoxShadow(color: (_isServiceTab ? AppColors.primary : const Color(0xFF8C42FF)).withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_isServiceTab ? '2024 宠友见面会' : '进口粮限时特惠', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 4),
                    Text(_isServiceTab ? '参加最大的宠物盛会！' : '全场满300减50', style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha: 0.9))),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999)),
                      child: Text(_isServiceTab ? '立即报名' : '去抢购', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: _isServiceTab ? AppColors.primary : const Color(0xFF8C42FF))),
                    ),
                  ],
                ),
              ),
              Icon(_isServiceTab ? Icons.celebration : Icons.card_giftcard, size: 48, color: Colors.white.withValues(alpha: 0.9)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterBar() {
    final catName = _isServiceTab
        ? serviceCategories.where((c) => c.id == _selectedCategory).map((c) => c.name).firstOrNull
        : shopCategories.where((c) => c.id == _selectedCategory).map((c) => c.name).firstOrNull;
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            catName != null ? '${catName}${_isServiceTab ? '商家' : '商品'}' : (_isServiceTab ? '推荐商家' : '热销好物'),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () => _showSortMenu(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _sortBy != 'recommended' ? AppColors.primary.withValues(alpha: 0.1) : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_sortLabel, style: TextStyle(fontSize: 12, color: _sortBy != 'recommended' ? AppColors.primary : AppColors.textSecondary)),
                      const SizedBox(width: 4),
                      Icon(Icons.swap_vert, size: 14, color: _sortBy != 'recommended' ? AppColors.primary : AppColors.textSecondary),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => setState(() => _isFilterOpen = true),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _selectedCategory != null ? AppColors.primary.withValues(alpha: 0.1) : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('筛选', style: TextStyle(fontSize: 12, color: _selectedCategory != null ? AppColors.primary : AppColors.textSecondary)),
                      const SizedBox(width: 4),
                      Icon(Icons.filter_list, size: 14, color: _selectedCategory != null ? AppColors.primary : AppColors.textSecondary),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_isServiceTab) {
      final list = _filteredServices;
      if (list.isEmpty) return _buildEmptyState();
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: list.map((item) => _buildServiceCard(item)).toList(),
        ),
      );
    } else {
      final list = _filteredProducts;
      if (list.isEmpty) return _buildEmptyState();
      return Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.72,
          children: list.map((item) => _buildProductCard(item)).toList(),
        ),
      );
    }
  }

  Widget _buildServiceCard(ServiceItem item) {
    return GestureDetector(
      onTap: () => context.push('/app/service/${item.id}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.medium),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: item.image,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200, child: const Icon(Icons.image_not_supported)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(item.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold))),
                      Text(item.distance, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star, size: 14, color: Colors.amber.shade600),
                      const SizedBox(width: 4),
                      Text('${item.rating}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      Text(' (${item.reviews})', style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                    child: Text(item.deal, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.primary)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(ProductItem item) {
    return GestureDetector(
      onTap: () => context.push('/app/product/${item.id}'),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.medium),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(imageUrl: item.image, fit: BoxFit.cover, errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200)),
                  ),
                  if (item.tags.contains('自营'))
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(6)),
                        child: const Text('自营', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(item.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600), maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Wrap(spacing: 4, runSpacing: 4, children: item.tags.map((t) => Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2), decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(4)), child: Text(t, style: TextStyle(fontSize: 10, color: AppColors.textSecondary)))).toList()),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('¥', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
                Text('${item.price}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), shape: BoxShape.circle),
                  child: Icon(Icons.add_shopping_cart, size: 16, color: AppColors.primary),
                ),
              ],
            ),
            Text('¥${item.originalPrice}', style: TextStyle(fontSize: 10, color: AppColors.textSecondary, decoration: TextDecoration.lineThrough)),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.all(48),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.filter_list, size: 48, color: AppColors.textSecondary.withValues(alpha: 0.3)),
            const SizedBox(height: 16),
            Text('暂无符合条件的内容', style: TextStyle(color: AppColors.textSecondary)),
            TextButton(
              onPressed: () => setState(() {
                _selectedCategory = null;
                _sortBy = 'recommended';
                _searchQuery = '';
              }),
              child: const Text('清除筛选', style: TextStyle(color: AppColors.primary)),
            ),
          ],
        ),
      ),
    );
  }

  void _showSortMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: _sortOptions
              .map((opt) => ListTile(
                    title: Text(opt['label']!),
                    onTap: () {
                      setState(() => _sortBy = opt['id']!);
                      Navigator.pop(ctx);
                    },
                  ))
              .toList(),
        ),
      ),
    );
  }

  Widget _buildFilterModal() {
    return Stack(
      children: [
        GestureDetector(
          onTap: () => setState(() => _isFilterOpen = false),
          child: Container(color: Colors.black54),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.7),
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('筛选与排序', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      IconButton(onPressed: () => setState(() => _isFilterOpen = false), icon: const Icon(Icons.close)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('分类', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: _isServiceTab
                        ? serviceCategories.map((c) => _filterChip(c.name, c.id, c.icon)).toList()
                        : shopCategories.map((c) => _filterChip(c.name, c.id, c.icon)).toList(),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => setState(() => _isFilterOpen = false),
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full))),
                      child: const Text('完成'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _filterChip(String label, int id, IconData icon) {
    final selected = _selectedCategory == id;
    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = selected ? null : id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary.withValues(alpha: 0.1) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? AppColors.primary : Colors.transparent, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(icon, size: 18, color: selected ? AppColors.primary : AppColors.textSecondary), const SizedBox(width: 8), Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: selected ? AppColors.primary : AppColors.textSecondary))],
        ),
      ),
    );
  }
}
