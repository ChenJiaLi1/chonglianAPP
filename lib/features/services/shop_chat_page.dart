import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import 'shop_data.dart';

/// 商品商家/客服聊天页
class ShopChatPage extends StatefulWidget {
  const ShopChatPage({super.key, required this.id});

  final String id;

  @override
  State<ShopChatPage> createState() => _ShopChatPageState();
}

class _ShopChatPageState extends State<ShopChatPage> {
  final _inputController = TextEditingController();
  final _scrollController = ScrollController();
  final List<_ChatMsg> _messages = [
    _ChatMsg(id: 1, text: '您好，请问有什么可以帮您？', isMe: false, time: '10:00'),
  ];

  static const _quickPhrases = ['在吗？', '有货吗？', '什么时候发货？', '支持退换吗？'];

  void _send(String text) {
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMsg(id: DateTime.now().millisecondsSinceEpoch, text: text, isMe: true, time: _formatTime()));
      _messages.add(_ChatMsg(id: DateTime.now().millisecondsSinceEpoch + 1, text: '亲，客服马上为您服务~', isMe: false, time: _formatTime()));
    });
    _scrollToBottom();
  }

  String _formatTime() {
    final now = DateTime.now();
    return '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(_scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 200), curve: Curves.easeOut);
      }
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shop = productShopData;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        titleSpacing: 0,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: shop.logo,
                width: 36,
                height: 36,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(color: Colors.grey.shade300),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(shop.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                Row(
                  children: [
                    Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
                    const SizedBox(width: 4),
                    Text('在线', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (_, i) => _buildBubble(_messages[i]),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: _quickPhrases.map((p) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ActionChip(
                  label: Text(p, style: const TextStyle(fontSize: 12)),
                  onPressed: () => _send(p),
                  backgroundColor: Colors.grey.shade100,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                ),
              )).toList(),
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 8 + MediaQuery.of(context).padding.bottom),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(icon: Icon(Icons.inventory_2_outlined, color: AppColors.textSecondary), onPressed: () {}),
                IconButton(icon: Icon(Icons.camera_alt_outlined, color: AppColors.textSecondary), onPressed: () {}),
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    decoration: InputDecoration(
                      hintText: '输入消息...',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                    onSubmitted: (_) {
                      final t = _inputController.text.trim();
                      _inputController.clear();
                      _send(t);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: () {
                    final t = _inputController.text.trim();
                    _inputController.clear();
                    _send(t);
                  },
                  icon: const Icon(Icons.send, size: 22),
                  style: IconButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBubble(_ChatMsg m) {
    return Align(
      alignment: m.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 280),
        child: Container(
          margin: EdgeInsets.only(bottom: 12, left: m.isMe ? 64 : 0, right: m.isMe ? 0 : 64),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: m.isMe ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(m.isMe ? 16 : 4),
              bottomRight: Radius.circular(m.isMe ? 4 : 16),
            ),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(m.text, style: TextStyle(fontSize: 14, color: m.isMe ? Colors.white : Colors.black87), softWrap: true),
              const SizedBox(height: 4),
              Text(m.time, style: TextStyle(fontSize: 10, color: m.isMe ? Colors.white70 : AppColors.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatMsg {
  _ChatMsg({required this.id, required this.text, required this.isMe, required this.time});
  final int id;
  final String text;
  final bool isMe;
  final String time;
}
