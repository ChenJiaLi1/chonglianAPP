import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'cart_data.dart';

/// 确认订单（商品结算）
class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: const Text('确认订单', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
      ),
      body: ListenableBuilder(
        listenable: CartState.instance,
        builder: (context, _) {
          final state = CartState.instance;
          final checked = state.checkedItems;
          final addr = state.defaultAddress;

          if (checked.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('没有选中商品', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 16),
                  TextButton(onPressed: () => context.pop(), child: const Text('返回购物车')),
                ],
              ),
            );
          }

          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 140),
                child: Column(
                  children: [
                    _buildAddressCard(context, addr),
                    const SizedBox(height: 16),
                    ..._buildOrderBlocks(checked),
                    const SizedBox(height: 16),
                    _buildPaymentCard(),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: _buildBottomBar(context, state, checked),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAddressCard(BuildContext context, ShippingAddress? addr) {
    return GestureDetector(
      onTap: () => context.push('/app/address'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 2))],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: const Icon(Icons.location_on, color: AppColors.primary, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(addr?.name ?? '请选择收货地址', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      Text(addr?.phone ?? '', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                      if (addr?.isDefault == true) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(4)),
                          child: const Text('默认', style: TextStyle(fontSize: 10, color: Colors.white)),
                        ),
                      ],
                      if (addr != null) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(4)),
                          child: Text(addr.tag, style: TextStyle(fontSize: 10, color: Colors.blue.shade700)),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(addr?.address ?? '点击选择或新增收货地址', style: TextStyle(fontSize: 13, color: AppColors.textSecondary), maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildOrderBlocks(List<CartItem> checked) {
    final Map<int, List<CartItem>> byShop = {};
    for (final item in checked) {
      byShop.putIfAbsent(item.shopId, () => []).add(item);
    }

    return byShop.entries.map((e) {
      final shopName = e.value.first.shopName;
      final items = e.value;
      final subtotal = items.fold<double>(0, (s, i) => s + i.price * i.quantity);
      const discount = 20.0;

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
                Icon(Icons.store_outlined, size: 18, color: Colors.grey.shade600),
                const SizedBox(width: 8),
                Text(shopName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            const Divider(height: 24),
            ...items.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CachedNetworkImage(
                          imageUrl: item.image,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500), maxLines: 2, overflow: TextOverflow.ellipsis),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(4)),
                              child: Text(item.spec, style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('¥${item.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
                                Text('x${item.quantity}', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('店铺优惠', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                Text('-¥$discount', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.primary)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('共 ${items.fold<int>(0, (s, i) => s + i.quantity)} 件 小计: ', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                Text('¥${(subtotal - discount).toStringAsFixed(0)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary)),
              ],
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildPaymentCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Icon(Icons.account_balance_wallet, size: 20, color: Colors.green.shade600),
          const SizedBox(width: 12),
          const Text('微信支付', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
          const Spacer(),
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primary, border: Border.all(color: AppColors.primary)),
            child: const Icon(Icons.check, size: 14, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, CartState state, List<CartItem> checked) {
    final total = checked.fold<double>(0, (s, i) => s + i.price * i.quantity) - 20;
    return Container(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, -4))],
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('实付款:', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  const Text('¥', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  Text(total.toStringAsFixed(0), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
                ],
              ),
            ],
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () => _submitOrder(context, state),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
            ),
            child: const Text('提交订单'),
          ),
        ],
      ),
    );
  }

  void _submitOrder(BuildContext context, CartState state) {
    final addr = state.defaultAddress;
    if (addr == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('请先选择收货地址')));
      return;
    }

    final checked = state.checkedItems;
    if (checked.isEmpty) return;

    final total = checked.fold<double>(0, (s, i) => s + i.price * i.quantity) - 20;
    final orderId = 'ORD-${DateTime.now().millisecondsSinceEpoch}';

    state.clearCheckedAfterOrder();
    context.push('/app/payment/result', extra: {'success': true, 'amount': total, 'orderId': orderId});
  }
}
