import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';

/// 我的预约/团购 - 服务订单
class ProfileAppointmentsPage extends StatelessWidget {
  const ProfileAppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: const Text('我的预约/团购', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: _serviceOrders.map((o) => _buildOrderCard(context, o)).toList(),
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, _ServiceOrder o) {
    final statusStyle = o.status == 'unused'
        ? (Colors.blue, '待使用')
        : o.status == 'used'
            ? (Colors.grey, '已核销')
            : (Colors.red, '已退款');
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
            children: o.status == 'unused'
                ? [
                    TextButton(onPressed: () {}, child: const Text('申请退款')),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.qr_code, size: 16),
                      label: const Text('去核销'),
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
                    ),
                  ]
                : [TextButton(onPressed: () => context.go('/app/services'), child: const Text('再来一单'))],
          ),
        ],
      ),
    );
  }
}

class _OrderItem {
  const _OrderItem(this.name, this.quantity);
  final String name;
  final int quantity;
}

class _ServiceOrder {
  const _ServiceOrder({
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
  final List<_OrderItem> items;
  final int total;
  final String status;
  final String date;
  final String image;
}

const _serviceOrders = [
  _ServiceOrder(
    id: 'SVC-20240328-01',
    store: '快乐爪爪洗护',
    items: [_OrderItem('全套洗护套餐', 1)],
    total: 199,
    status: 'unused',
    date: '2024-03-28',
    image: 'https://images.unsplash.com/photo-1516734212186-a967f81ad0d7?auto=format&fit=crop&w=200&q=80',
  ),
  _ServiceOrder(
    id: 'SVC-20240315-02',
    store: '爱宠摄影工作室',
    items: [_OrderItem('亲子写真套餐', 1)],
    total: 399,
    status: 'used',
    date: '2024-03-15',
    image: 'https://images.unsplash.com/photo-1548199973-03cce0bbc87b?auto=format&fit=crop&w=200&q=80',
  ),
];
