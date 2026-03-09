import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';

/// 我的订单 - 商品订单
class ProfileOrdersPage extends StatelessWidget {
  const ProfileOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: const Text('我的订单', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: _productOrders.map((o) => _buildOrderCard(context, o)).toList(),
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, _ProductOrder o) {
    final statusStyle = o.status == 'shipping'
        ? (Colors.blue, '运输中')
        : o.status == 'completed'
            ? (Colors.grey, '已完成')
            : (Colors.red, '已取消');
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.medium),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('订单号: ${o.id}', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusStyle.$1.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(statusStyle.$2, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: statusStyle.$1)),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(imageUrl: o.image, width: 64, height: 64, fit: BoxFit.cover, errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(o.store, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ...o.items.map((i) => Text('${i.name} x${i.quantity}', style: TextStyle(fontSize: 12, color: AppColors.textSecondary))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(o.date, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              Text('实付: ¥${o.total}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: o.status == 'shipping'
                ? [
                    TextButton(onPressed: () {}, child: const Text('查看物流')),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
                      child: const Text('确认收货'),
                    ),
                  ]
                : [TextButton(onPressed: () {}, child: const Text('申请售后'))],
          ),
        ],
      ),
    );
  }
}

class _ProductOrderItem {
  const _ProductOrderItem(this.name, this.quantity);
  final String name;
  final int quantity;
}

class _ProductOrder {
  const _ProductOrder({
    required this.id,
    required this.store,
    required this.items,
    required this.total,
    required this.status,
    required this.date,
    required this.image,
  });
  final String id;
  final String store;
  final List<_ProductOrderItem> items;
  final int total;
  final String status;
  final String date;
  final String image;
}

const _productOrders = [
  _ProductOrder(
    id: 'ORD-20240325-01',
    store: '宠物生活馆',
    items: [_ProductOrderItem('全价猫粮 10kg', 1), _ProductOrderItem('猫咪冻干零食', 2)],
    total: 418,
    status: 'shipping',
    date: '2024-03-25',
    image: 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?auto=format&fit=crop&w=200&q=80',
  ),
  _ProductOrder(
    id: 'ORD-20240310-02',
    store: '萌宠用品店',
    items: [_ProductOrderItem('猫抓板', 1)],
    total: 58,
    status: 'completed',
    date: '2024-03-10',
    image: 'https://images.unsplash.com/photo-1545249390-6bdfa286032f?auto=format&fit=crop&w=200&q=80',
  ),
];
