import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/app_colors.dart';
import 'shop_data.dart';

/// 服务商家店铺页
class ServiceShopDetailPage extends StatefulWidget {
  const ServiceShopDetailPage({super.key, required this.id});

  final String id;

  @override
  State<ServiceShopDetailPage> createState() => _ServiceShopDetailPageState();
}

class _ServiceShopDetailPageState extends State<ServiceShopDetailPage> {
  String _activeTab = 'services';
  final List<bool> _couponClaimed = [false, false];

  void _claimCoupon(int i) {
    setState(() => _couponClaimed[i] = true);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('领取成功')));
  }

  void _callPhone() {
    launchUrl(Uri.parse('tel:${serviceShopData.phone}'));
  }

  @override
  Widget build(BuildContext context) {
    final shop = serviceShopData;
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
                    imageUrl: shop.image,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) => Container(color: Colors.grey.shade800),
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
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.2), shape: BoxShape.circle),
                              child: const Icon(Icons.arrow_back, color: Colors.white),
                            ),
                            onPressed: () => context.pop(),
                          ),
                          Row(
                            children: [
                              IconButton(icon: _navIcon(Icons.search), onPressed: () {}),
                              IconButton(icon: _navIcon(Icons.share), onPressed: () {}),
                              IconButton(icon: _navIcon(Icons.more_horiz), onPressed: () {}),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -48),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12, offset: const Offset(0, 4))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(shop.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.star, size: 18, color: AppColors.primary),
                        const SizedBox(width: 4),
                        Text('${shop.rating}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary)),
                        Text(' (${shop.reviews}评价)', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        Text(' | ', style: TextStyle(fontSize: 12, color: Colors.grey.shade300)),
                        Text('¥${shop.perCapita}/人', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: shop.tags.map((t) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(4)),
                        child: Text(t, style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                      )).toList(),
                    ),
                    const Divider(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.location_on_outlined, size: 18, color: AppColors.textSecondary),
                                  const SizedBox(width: 4),
                                  Expanded(child: Text(shop.address, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis)),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Padding(
                                padding: const EdgeInsets.only(left: 22),
                                child: Text('距您 ${shop.distance}', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.only(left: 12),
                          decoration: BoxDecoration(border: Border(left: BorderSide(color: Colors.grey.shade200))),
                          child: Row(
                            children: [
                              IconButton(
                                icon: Icon(Icons.chat_bubble_outline, size: 22, color: AppColors.textSecondary),
                                onPressed: () => context.push('/app/service-chat/${widget.id}'),
                              ),
                              IconButton(
                                icon: Icon(Icons.phone, size: 22, color: AppColors.primary),
                                onPressed: _callPhone,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 56, 16, 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(shop.coupons.length, (i) {
                    final c = shop.coupons[i];
                    final claimed = _couponClaimed[i];
                    return Container(
                      width: 160,
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.red.shade100),
                      ),
                      child: Row(
                        children: [
                          Text('¥${c.value}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(c.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                Text(c.condition, style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () => claimed ? null : _claimCoupon(i),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: claimed ? Colors.grey.shade200 : Colors.red,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(claimed ? '已领' : '领', style: TextStyle(fontSize: 10, color: claimed ? AppColors.textSecondary : Colors.white, fontWeight: FontWeight.w500)),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarDelegate(
              tabs: const ['服务', '评价', '商家'],
              activeTab: _activeTab,
              onTap: (t) => setState(() => _activeTab = t == '服务' ? 'services' : t == '评价' ? 'reviews' : 'info'),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: _buildTabContent(shop),
            ),
          ),
        ],
      ),
    );
  }

  Widget _navIcon(IconData icon) => Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.2), shape: BoxShape.circle),
    child: Icon(icon, color: Colors.white, size: 22),
  );

  Widget _buildTabContent(ServiceShopData shop) {
    switch (_activeTab) {
      case 'services':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('热门服务', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...shop.services.map((s) => _buildServiceItem(s)),
          ],
        );
      case 'reviews':
        return _buildReviewsTab(shop);
      case 'info':
        return _buildInfoTab(shop);
      default:
        return const SizedBox();
    }
  }

  Widget _buildServiceItem(ServiceShopItem s) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(imageUrl: s.image, width: 80, height: 80, fit: BoxFit.cover, errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(border: Border.all(color: AppColors.primary), borderRadius: BorderRadius.circular(4)),
                      child: const Text('团购', style: TextStyle(fontSize: 10, color: AppColors.primary)),
                    ),
                    const SizedBox(width: 8),
                    Text('已售${s.sold}', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text('¥', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
                        Text('${s.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
                        const SizedBox(width: 4),
                        Text('¥${s.originalPrice.toStringAsFixed(0)}', style: TextStyle(fontSize: 11, color: AppColors.textSecondary, decoration: TextDecoration.lineThrough)),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () => context.push('/app/service/${s.id}'),
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), minimumSize: Size.zero),
                      child: const Text('预订'),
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

  Widget _buildReviewsTab(ServiceShopData shop) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
          child: Row(
            children: [
              Column(
                children: [
                  Text('${shop.rating}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  Text('综合评分', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                ],
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: [
                    _starRow('服务态度'),
                    const SizedBox(height: 8),
                    _starRow('环境卫生'),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ...shop.reviewList.map((r) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(radius: 16, backgroundColor: Colors.grey.shade300),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.user, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        Text(r.date, style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  Row(children: List.generate(5, (_) => Icon(Icons.star, size: 14, color: Colors.amber.shade600))),
                ],
              ),
              const SizedBox(height: 8),
              Text(r.content, style: const TextStyle(fontSize: 13), maxLines: 5, overflow: TextOverflow.ellipsis),
              if (r.images.isNotEmpty) ...[
                const SizedBox(height: 8),
                SizedBox(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: r.images.length,
                    itemBuilder: (_, i) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CachedNetworkImage(imageUrl: r.images[i], width: 80, height: 80, fit: BoxFit.cover),
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.thumb_up_outlined, size: 14, color: AppColors.textSecondary),
                  label: Text('赞', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _starRow(String label) => Row(
    children: [
      Text(label, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      const SizedBox(width: 8),
      ...List.generate(5, (_) => Icon(Icons.star, size: 14, color: AppColors.primary)),
    ],
  );

  Widget _buildInfoTab(ServiceShopData shop) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('商家信息', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text(shop.announcement, style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
              const SizedBox(height: 16),
              _infoRow(Icons.location_on_outlined, shop.address, '距离地铁10号线团结湖站D口步行800m'),
              _infoRow(Icons.access_time, shop.hours, null),
              _infoRow(Icons.phone_outlined, shop.phone, null),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('店内设施', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _facilityItem(Icons.wifi, '免费WiFi'),
                  _facilityItem(Icons.local_parking, '免费停车'),
                  _facilityItem(Icons.coffee, '休息区'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _infoRow(IconData icon, String text, String? sub) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.textSecondary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text, style: const TextStyle(fontSize: 14)),
              if (sub != null) Text(sub, style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _facilityItem(IconData icon, String label) => Column(
    children: [
      Icon(icon, size: 24, color: AppColors.textSecondary),
      const SizedBox(height: 8),
      Text(label, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
    ],
  );
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  _TabBarDelegate({required this.tabs, required this.activeTab, required this.onTap});

  final List<String> tabs;
  final String activeTab;
  final void Function(String) onTap;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      child: Row(
        children: tabs.map((t) {
          final key = t == '服务' ? 'services' : t == '评价' ? 'reviews' : 'info';
          final isActive = activeTab == key;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(t),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: isActive ? AppColors.primary : Colors.transparent, width: 2)),
                ),
                child: Text(t, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, fontWeight: isActive ? FontWeight.bold : FontWeight.normal, color: isActive ? Colors.black87 : AppColors.textSecondary)),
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
