import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'profile_data.dart';

/// 我的：个人中心
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = defaultProfile;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              _buildProfileCard(context, profile),
              _buildStats(),
              _buildVipBanner(),
              _buildMenuList(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('我的', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          IconButton(
            onPressed: () => context.push('/app/profile/settings'),
            icon: const Icon(Icons.settings_outlined, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, UserProfile profile) {
    return GestureDetector(
      onTap: () => context.push('/app/profile/detail'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: profile.avatar,
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => Icon(Icons.person, size: 40, color: AppColors.textSecondary),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(profile.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 4),
                      Icon(Icons.chevron_right, size: 20, color: Colors.grey.shade400),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(profile.bio, style: TextStyle(fontSize: 14, color: AppColors.textSecondary), maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem('128', '喜欢'),
          Container(width: 1, height: 16, color: Colors.grey.shade300),
          _statItem('56', '关注'),
          Container(width: 1, height: 16, color: Colors.grey.shade300),
          _statItem('1.2k', '访客'),
        ],
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildVipBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Color(0xFF2c2c2c), Color(0xFF1a1a1a)],
          ),
          borderRadius: BorderRadius.circular(AppRadius.medium),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.vipGold.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.bolt, size: 24, color: AppColors.vipGold),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('激活 VIP 特权', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.vipGold)),
                  Text('查看谁喜欢了你，无限右滑', style: TextStyle(fontSize: 12, color: AppColors.vipGold.withValues(alpha: 0.8))),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.vipGold,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: const Text('立即开通', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuList(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 100),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 20, offset: const Offset(0, -4))],
      ),
      child: Column(
        children: [
          _menuItem(context, Icons.favorite_outline, '我喜欢的', null, null, Colors.red, '/app/profile/likes'),
          _menuItem(context, Icons.pets, '宠物档案', '管理爱宠信息', null, Colors.orange, '/app/profile/pets'),
          _menuItem(context, Icons.calendar_today_outlined, '我的预约/团购', null, '1', Colors.purple, '/app/profile/appointments'),
          _menuItem(context, Icons.shopping_bag_outlined, '我的订单', null, '1', Colors.indigo, '/app/profile/orders'),
          _menuItem(context, Icons.verified_user_outlined, '认证中心', null, '去认证', Colors.blue, '/app/profile/verification'),
          _menuItem(context, Icons.help_outline, '帮助与反馈', null, null, Colors.green, '/app/profile/help'),
          _menuItem(context, Icons.settings_outlined, '设置', null, null, Colors.grey, '/app/profile/settings'),
        ],
      ),
    );
  }

  Widget _menuItem(BuildContext context, IconData icon, String label, String? subLabel, String? badge, Color color, String route) {
    final isNumberBadge = badge != null && int.tryParse(badge) != null;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => context.push(route),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 20, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    if (subLabel != null) Text(subLabel, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              if (badge != null)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: isNumberBadge ? 8 : 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isNumberBadge ? Colors.red : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Text(badge, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: isNumberBadge ? Colors.white : AppColors.textSecondary)),
                ),
              if (badge != null) const SizedBox(width: 8),
              Icon(Icons.chevron_right, size: 20, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }
}
