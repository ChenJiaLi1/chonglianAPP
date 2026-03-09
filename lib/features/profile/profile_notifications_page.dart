import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';

/// 通知消息列表
class _NotificationItem {
  const _NotificationItem({
    required this.id,
    required this.type,
    required this.title,
    required this.content,
    required this.time,
    required this.icon,
    required this.color,
  });
  final int id;
  final String type;
  final String title;
  final String content;
  final String time;
  final IconData icon;
  final Color color;
}

/// 通知消息页
class ProfileNotificationsPage extends StatelessWidget {
  const ProfileNotificationsPage({super.key});

  static const _notifications = [
    _NotificationItem(
      id: 1,
      type: 'like',
      title: '新的喜欢',
      content: 'Max 刚刚喜欢了你的宠物',
      time: '10分钟前',
      icon: Icons.favorite,
      color: Colors.red,
    ),
    _NotificationItem(
      id: 2,
      type: 'message',
      title: '新消息',
      content: 'Luna 发来了一条私信',
      time: '1小时前',
      icon: Icons.chat_bubble_outline,
      color: Colors.blue,
    ),
    _NotificationItem(
      id: 3,
      type: 'system',
      title: '系统通知',
      content: '恭喜！你的宠物档案已通过审核',
      time: '昨天',
      icon: Icons.star,
      color: Colors.amber,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: const Text('通知消息', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _notifications.length,
        itemBuilder: (context, i) {
          final n = _notifications[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 2))],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: n.color.withValues(alpha: 0.1), shape: BoxShape.circle),
                  child: Icon(n.icon, size: 22, color: n.color),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(n.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                          Text(n.time, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(n.content, style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
