import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'cart_data.dart';

/// 购物车页
class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  bool _isEditMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('购物车', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
        actions: [
          ListenableBuilder(
            listenable: CartState.instance,
            builder: (context, _) {
              if (CartState.instance.shops.isEmpty) return const SizedBox();
              return TextButton(
                onPressed: () => setState(() => _isEditMode = !_isEditMode),
                child: Text(_isEditMode ? '完成' : '管理', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: CartState.instance,
        builder: (context, _) {
          final state = CartState.instance;
          final shops = state.shops;

          if (shops.isEmpty) {
            return _buildEmpty(context);
          }

          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 140),
                child: Column(
                  children: shops.map((shop) => _buildShopCard(context, state, shop)).toList(),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: _buildBottomBar(context, state),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.store_outlined, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text('购物车是空的', style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => context.go('/app/services'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
            ),
            child: const Text('去逛逛'),
          ),
        ],
      ),
    );
  }

  Widget _buildShopCard(BuildContext context, CartState state, CartShop shop) {
    final allChecked = shop.items.every((i) => i.checked);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => state.toggleShopCheck(shop.shopId),
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: allChecked ? AppColors.primary : Colors.transparent,
                    border: Border.all(color: allChecked ? AppColors.primary : Colors.grey.shade400, width: 2),
                  ),
                  child: allChecked ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
                ),
              ),
              const SizedBox(width: 12),
              Icon(Icons.store_outlined, size: 18, color: Colors.grey.shade600),
              const SizedBox(width: 6),
              Text(shop.shopName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const Divider(height: 24),
          ...shop.items.map((item) => _buildItemRow(context, state, item)),
        ],
      ),
    );
  }

  Widget _buildItemRow(BuildContext context, CartState state, CartItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => state.toggleItemCheck(item.shopId, item.id),
            child: Container(
              width: 22,
              height: 22,
              margin: const EdgeInsets.only(top: 36),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: item.checked ? AppColors.primary : Colors.transparent,
                border: Border.all(color: item.checked ? AppColors.primary : Colors.grey.shade400, width: 2),
              ),
              child: item.checked ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
            ),
          ),
          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              imageUrl: item.image,
              width: 96,
              height: 96,
              fit: BoxFit.cover,
              errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200, child: const Icon(Icons.image_not_supported)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500), maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(6)),
                  child: Text(item.spec, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('¥${item.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(999)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () => state.updateQuantity(item.shopId, item.id, -1),
                            child: Icon(Icons.remove, size: 18, color: item.quantity <= 1 ? Colors.grey : Colors.grey.shade700),
                          ),
                          SizedBox(width: 24, child: Center(child: Text('${item.quantity}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)))),
                          GestureDetector(
                            onTap: () => state.updateQuantity(item.shopId, item.id, 1),
                            child: Icon(Icons.add, size: 18, color: Colors.grey.shade700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, CartState state) {
    return ListenableBuilder(
      listenable: CartState.instance,
      builder: (context, _) {
        final s = CartState.instance;
        return Container(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + MediaQuery.of(context).padding.bottom),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, -4))],
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => s.toggleAllCheck(),
                    child: Row(
                      children: [
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: s.isAllChecked ? AppColors.primary : Colors.transparent,
                            border: Border.all(color: s.isAllChecked ? AppColors.primary : Colors.grey.shade400, width: 2),
                          ),
                          child: s.isAllChecked ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
                        ),
                        const SizedBox(width: 8),
                        Text('全选', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  const Spacer(),
                  if (!_isEditMode) ...[
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('合计: ¥${s.totalAmount.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
                        Text('不含运费', style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                      ],
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: () {
                        if (s.checkedCount == 0) {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('请先选择商品')));
                          return;
                        }
                        context.push('/app/checkout');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
                      ),
                      child: Text('去结算 (${s.checkedCount})'),
                    ),
                  ] else
                    TextButton(
                      onPressed: () {
                        s.removeChecked();
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('已删除选中商品')));
                      },
                      style: TextButton.styleFrom(foregroundColor: Colors.red),
                      child: Text('删除 (${s.checkedCount})'),
                    ),
                ],
              ),
            );
          },
        );
  }
}
