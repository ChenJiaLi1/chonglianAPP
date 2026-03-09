import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'services_data.dart';

/// 服务详情页
class ServiceDetailPage extends StatelessWidget {
  const ServiceDetailPage({super.key, required this.id});

  final String id;

  ServiceItem get _service {
    final i = int.tryParse(id);
    if (i == null) return services.first;
    for (final s in services) {
      if (s.id == i) return s;
    }
    return services.first;
  }

  @override
  Widget build(BuildContext context) {
    final s = _service;
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 256,
            pinned: true,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.3), shape: BoxShape.circle),
                child: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              onPressed: () => context.pop(),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.3), shape: BoxShape.circle),
                  child: const Icon(Icons.share, color: Colors.white),
                ),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl: s.image,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(color: Colors.grey.shade300),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.star, size: 18, color: Colors.amber.shade600),
                      const SizedBox(width: 4),
                      Text('${s.rating}', style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(' (${s.reviews} 条评价) · ${s.distance}', style: TextStyle(color: AppColors.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(4)),
                          child: const Text('特惠', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                        const SizedBox(width: 8),
                        Text(s.deal, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.primary)),
                      ],
                    ),
                  ),
                  if (s.address.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    _infoRow(Icons.location_on_outlined, s.address),
                    if (s.hours.isNotEmpty) _infoRow(Icons.access_time, s.hours),
                    if (s.phone.isNotEmpty) _infoRow(Icons.phone_outlined, s.phone),
                  ],
                  if (s.description.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    const Text('关于商家', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(s.description, style: TextStyle(fontSize: 14, height: 1.6, color: AppColors.textSecondary)),
                  ],
                  const SizedBox(height: 24),
                  const Text('用户评价', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(radius: 16, backgroundColor: Colors.grey.shade300),
                            const SizedBox(width: 8),
                            const Text('爱宠达人', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                            const Spacer(),
                            Row(children: List.generate(5, (_) => Icon(Icons.star, size: 14, color: Colors.amber.shade600))),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text('服务非常棒，狗狗洗得很干净，美容师也很有耐心！强烈推荐！', style: TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + MediaQuery.of(context).padding.bottom),
        decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade200))),
        child: Row(
          children: [
            _bottomBtn(Icons.store_outlined, '商铺', () => context.push('/app/service-shop/${s.id}')),
            _bottomBtn(Icons.chat_bubble_outline, '咨询', () => context.push('/app/service-chat/${s.id}')),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () => context.push('/app/service-checkout', extra: {
                  'id': s.id,
                  'name': s.name,
                  'deal': s.deal,
                  'image': s.image,
                }),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
                ),
                child: const Text('立即抢购'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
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
