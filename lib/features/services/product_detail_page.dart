import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'services_data.dart';
import 'cart_data.dart';

/// 商品详情页
class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key, required this.id});

  final String id;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  String _selectedSpec = '';
  bool _isLiked = false;

  ProductItem get _product {
    final i = int.tryParse(widget.id);
    if (i == null) return products.first;
    for (final p in products) {
      if (p.id == i) return p;
    }
    return products.first;
  }

  @override
  void initState() {
    super.initState();
    final p = _product;
    _selectedSpec = p.specs.isNotEmpty ? p.specs.first : '';
  }

  @override
  Widget build(BuildContext context) {
    final p = _product;
    final specs = p.specs.isEmpty ? ['默认'] : p.specs;
    if (_selectedSpec.isEmpty && specs.isNotEmpty) _selectedSpec = specs.first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: MediaQuery.of(context).size.width,
            pinned: true,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.5), shape: BoxShape.circle),
                child: const Icon(Icons.arrow_back),
              ),
              onPressed: () => context.pop(),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.5), shape: BoxShape.circle),
                  child: Icon(Icons.favorite, color: _isLiked ? Colors.red : null),
                ),
                onPressed: () => setState(() => _isLiked = !_isLiked),
              ),
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.5), shape: BoxShape.circle),
                  child: const Icon(Icons.share),
                ),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl: p.image,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(color: Colors.grey.shade300),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text('¥', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
                          Text('${p.price}', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.primary)),
                          const SizedBox(width: 8),
                          Text('¥${p.originalPrice}', style: TextStyle(fontSize: 14, color: AppColors.textSecondary, decoration: TextDecoration.lineThrough)),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(999)),
                            child: Text('已售 ${p.sales}+', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(p.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: p.tags.map((t) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                          child: Text(t, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.primary)),
                        )).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                if (specs.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(20),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('规格选择', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: specs.map((s) => GestureDetector(
                            onTap: () => setState(() => _selectedSpec = s),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              decoration: BoxDecoration(
                                color: _selectedSpec == s ? AppColors.primary.withValues(alpha: 0.1) : Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: _selectedSpec == s ? AppColors.primary : Colors.transparent, width: 2),
                              ),
                              child: Text(s, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: _selectedSpec == s ? AppColors.primary : AppColors.textSecondary)),
                            ),
                          )).toList(),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(20),
                  color: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('商品详情', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Text(p.description.isEmpty ? '高品质宠物用品，深受铲屎官喜爱。' : p.description, style: TextStyle(fontSize: 14, height: 1.6, color: AppColors.textSecondary)),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(Icons.local_shipping_outlined, size: 18, color: AppColors.textSecondary),
                          const SizedBox(width: 8),
                          Text('全场包邮 · 48小时发货 · 7天无理由退换', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + MediaQuery.of(context).padding.bottom),
        decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade200))),
        child: Row(
          children: [
            _bottomBtn(Icons.store_outlined, '店铺', () => context.push('/app/product-shop/${p.id}')),
            _bottomBtn(Icons.chat_bubble_outline, '客服', () => context.push('/app/shop-chat/${p.id}')),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton(
                onPressed: () => _addToCart(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
                ),
                child: const Text('加入购物车'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () => context.push('/app/checkout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
                ),
                child: const Text('立即购买'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addToCart(BuildContext context) {
    final p = _product;
    CartState.instance.addItem(CartItem(
      id: DateTime.now().millisecondsSinceEpoch % 100000,
      name: p.name,
      spec: _selectedSpec.isEmpty ? '默认' : _selectedSpec,
      price: p.price,
      quantity: 1,
      image: p.image,
      productId: p.id,
      shopId: 101,
      shopName: '快乐爪爪自营店',
    ));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('已加入购物车')));
  }

  Widget _bottomBtn(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
