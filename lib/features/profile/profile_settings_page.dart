import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';

/// 设置页
class ProfileSettingsPage extends StatelessWidget {
  const ProfileSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: const Text('账号设置', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSettingGroup([
              _SettingItem(icon: Icons.notifications_outlined, label: '消息通知', onTap: () => context.push('/app/profile/notifications')),
              _SettingItem(icon: Icons.lock_outline, label: '隐私设置', onTap: () {}),
              _SettingItem(icon: Icons.dark_mode_outlined, label: '深色模式', value: '跟随系统', onTap: () {}),
              _SettingItem(icon: Icons.language, label: '多语言', value: '简体中文', onTap: () {}),
            ]),
            const SizedBox(height: 16),
            _buildSettingGroup([
              _SettingItem(icon: Icons.logout, label: '退出登录', isDestructive: true, onTap: () => _showLogoutDialog(context)),
            ]),
            const SizedBox(height: 32),
            Text('PetLink v1.0.0', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingGroup(List<_SettingItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.medium),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: items.asMap().entries.map((e) {
          final item = e.value;
          final isLast = e.key == items.length - 1;
          return Column(
            children: [
              _buildItem(item),
              if (!isLast) Divider(height: 1, color: Colors.grey.shade100),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildItem(_SettingItem item) {
    return ListTile(
      leading: Icon(item.icon, size: 22, color: item.isDestructive ? Colors.red : AppColors.textSecondary),
      title: Text(
        item.label,
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: item.isDestructive ? Colors.red : AppColors.textPrimary),
      ),
      trailing: item.value != null
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(item.value!, style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                if (!item.isDestructive) const SizedBox(width: 4),
                if (!item.isDestructive) Icon(Icons.chevron_right, size: 20, color: AppColors.textSecondary),
              ],
            )
          : item.isDestructive ? null : Icon(Icons.chevron_right, size: 20, color: AppColors.textSecondary),
      onTap: item.onTap,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('退出登录'),
        content: const Text('确定要退出当前账号吗？'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('取消')),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.go('/onboarding');
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('退出'),
          ),
        ],
      ),
    );
  }
}

class _SettingItem {
  const _SettingItem({required this.icon, required this.label, this.value, this.isDestructive = false, required this.onTap});
  final IconData icon;
  final String label;
  final String? value;
  final bool isDestructive;
  final VoidCallback onTap;
}
