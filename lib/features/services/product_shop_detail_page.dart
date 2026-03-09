import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import 'shop_data.dart';

/// 商品店铺页
class ProductShopDetailPage extends StatefulWidget {
  const ProductShopDetailPage({super.key, required this.id});

  final String id;

  @override
  State<ProductShopDetailPage> createState() => _ProductShopDetailPageState();
}

class _ProductShopDetailPageState extends State<ProductShopDetailPage> {
  String _activeTab = '首页';
  bool _isFollowed = false;
  String _sortBy = 'default';
  bool _isGrid = true;

  List<ProductShopItem> get _sortedProducts {
    final list = List<ProductShopItem>.from(productShopData.products);
    if (_sortBy == 'sales') {
      list.sort((a, b) => b.sold.compareTo(a.sold));
    } else if (_sortBy == 'price_asc') {
      list.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sortBy == 'price_desc') {
      list.sort((a, b) => b.price.compareTo(a.price));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final shop = productShopData;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              children: [
                SizedBox(
                  height: 192,
                  width: double.infinity,
                  child: CachedNetworkImage(
                    imageUrl: shop.banner,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) => Container(color: Colors.grey.shade800),
                  ),
                ),
                Container(
                  height: 192,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withValues(alpha: 0.7)],
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          IconButton(
                            icon: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.2), shape: BoxShape.circle),
                              child: const Icon(Icons.arrow_back, color: Colors.white),
                            ),
                            onPressed: () => context.pop(),
                          ),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(999)),
                              child: Row(
                                children: [
                                  Icon(Icons.search, size: 20, color: Colors.white.withValues(alpha: 0.9)),
                                  const SizedBox(width: 8),
                                  Text('搜本店商品', style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.9))),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.2), shape: BoxShape.circle),
                              child: const Icon(Icons.more_horiz, color: Colors.white),
                            ),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: CachedNetworkImage(
                          imageUrl: shop.logo,
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                          errorWidget: (_, __, ___) => Container(color: Colors.grey.shade600),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(shop.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text('${shop.followers}粉丝', style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha: 0.9))),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(4)),
                                  child: Row(
                                    children: [
                                      Icon(Icons.star, size: 12, color: Colors.amber.shade300),
                                      const SizedBox(width: 4),
                                      Text('${shop.rating}', style: const TextStyle(fontSize: 11, color: Colors.white)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() => _isFollowed = !_isFollowed);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_isFollowed ? '关注成功' : '已取消关注')));
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: _isFollowed ? Colors.white.withValues(alpha: 0.2) : AppColors.primary,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(_isFollowed ? '已关注' : '+ 关注', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _ProductTabDelegate(
              tabs: const ['首页', '全部宝贝'],
              activeTab: _activeTab,
              onTap: (t) => setState(() => _activeTab = t),
            ),
          ),
          if (_activeTab == '首页') ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 80,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: shop.coupons.length,
                        itemBuilder: (_, i) {
                          final c = shop.coupons[i];
                          return Container(
                            width: 140,
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              children: [
                                Text('¥${c['value']}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primary)),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    c['condition'] as String,
                                    style: TextStyle(fontSize: 11, color: AppColors.primary),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(999)),
                                  child: const Text('领取', style: TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w500)),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('镇店之宝', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: shop.products.length > 4 ? 4 : shop.products.length,
                      itemBuilder: (_, i) => _buildProductCard(shop.products[i]),
                    ),
                  ],
                ),
              ),
            ),
          ] else ...[
            SliverToBoxAdapter(
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        _sortBtn('综合', 'default'),
                        const SizedBox(width: 16),
                        _sortBtn('销量', 'sales'),
                        const SizedBox(width: 16),
                        _sortBtn('价格', 'price_asc', altKey: 'price_desc'),
                      ],
                    ),
                    IconButton(
                      icon: Icon(_isGrid ? Icons.view_list : Icons.grid_view, size: 22),
                      onPressed: () => setState(() => _isGrid = !_isGrid),
                    ),
                  ],
                ),
              ),
            ),
            if (_isGrid)
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.72,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => _buildProductCard(_sortedProducts[i]),
                    childCount: _sortedProducts.length,
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildProductRow(_sortedProducts[i]),
                    ),
                    childCount: _sortedProducts.length,
                  ),
                ),
              ),
          ],
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + MediaQuery.of(context).padding.bottom),
        decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, -2))]),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => context.push('/app/shop-chat/${widget.id}'),
                icon: const Icon(Icons.chat_bubble_outline, size: 20),
                label: const Text('联系客服'),
                style: OutlinedButton.styleFrom(foregroundColor: AppColors.primary, side: const BorderSide(color: AppColors.primary)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.search, size: 20),
                label: const Text('搜本店'),
                style: OutlinedButton.styleFrom(foregroundColor: AppColors.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sortBtn(String label, String key, {String? altKey}) {
    final isActive = _sortBy == key || _sortBy == altKey;
    return GestureDetector(
      onTap: () => setState(() {
        if (key == 'price_asc') {
          _sortBy = _sortBy == 'price_asc' ? 'price_desc' : 'price_asc';
        } else {
          _sortBy = key;
        }
      }),
      child: Text(label, style: TextStyle(fontSize: 13, fontWeight: isActive ? FontWeight.bold : FontWeight.normal, color: isActive ? AppColors.primary : AppColors.textSecondary)),
    );
  }

  Widget _buildProductCard(ProductShopItem p) {
    return GestureDetector(
      onTap: () => context.push('/app/product/${p.id}'),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: CachedNetworkImage(
                  imageUrl: p.image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('¥', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      Text('${p.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      const SizedBox(width: 4),
                      Text('¥${p.originalPrice.toStringAsFixed(0)}', style: TextStyle(fontSize: 10, color: AppColors.textSecondary, decoration: TextDecoration.lineThrough)),
                    ],
                  ),
                  Text('${p.sold}人付款', style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductRow(ProductShopItem p) {
    return GestureDetector(
      onTap: () => context.push('/app/product/${p.id}'),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: p.image,
                width: 96,
                height: 96,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('¥', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      Text('${p.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      const SizedBox(width: 4),
                      Text('¥${p.originalPrice.toStringAsFixed(0)}', style: TextStyle(fontSize: 11, color: AppColors.textSecondary, decoration: TextDecoration.lineThrough)),
                    ],
                  ),
                  Text('${p.sold}人付款', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductTabDelegate extends SliverPersistentHeaderDelegate {
  _ProductTabDelegate({required this.tabs, required this.activeTab, required this.onTap});

  final List<String> tabs;
  final String activeTab;
  final void Function(String) onTap;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      child: Row(
        children: tabs.map((t) {
          final isActive = activeTab == t;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(t),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: isActive ? AppColors.primary : Colors.transparent, width: 2)),
                ),
                child: Text(t, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, fontWeight: isActive ? FontWeight.bold : FontWeight.normal, color: isActive ? AppColors.primary : AppColors.textSecondary)),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  @override
  double get maxExtent => 48;

  @override
  double get minExtent => 48;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => true;
}
