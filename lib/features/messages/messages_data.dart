/// 消息页 Mock 数据

class MatchItem {
  const MatchItem({required this.id, required this.name, required this.image});
  final int id;
  final String name;
  final String image;
}

class MessageItem {
  const MessageItem({
    required this.id,
    required this.user,
    required this.avatar,
    required this.lastMessage,
    required this.time,
    this.unread = 0,
  });
  final int id;
  final String user;
  final String avatar;
  final String lastMessage;
  final String time;
  final int unread;
}

const matches = [
  MatchItem(id: 1, name: 'Bella', image: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&w=100&q=80'),
  MatchItem(id: 2, name: 'Max', image: 'https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?auto=format&fit=crop&w=100&q=80'),
  MatchItem(id: 3, name: 'Luna', image: 'https://images.unsplash.com/photo-1513245543132-31f507417b26?auto=format&fit=crop&w=100&q=80'),
  MatchItem(id: 4, name: 'Charlie', image: 'https://images.unsplash.com/photo-1537151608828-ea2b11777ee8?auto=format&fit=crop&w=100&q=80'),
];

class ChatMessage {
  const ChatMessage({required this.id, required this.text, required this.isMe, required this.time});
  final int id;
  final String text;
  final bool isMe;
  final String time;
}

// 聊天 mock 消息（按会话 id 对应）
Map<int, List<ChatMessage>> get chatMessages => {
      1: [
        const ChatMessage(id: 1, text: '嗨！看了你的主页，你的狗狗真可爱！', isMe: true, time: '9:41'),
        const ChatMessage(id: 2, text: '谢谢！嘿！想一起出来遛弯吗？', isMe: false, time: '9:42'),
        const ChatMessage(id: 3, text: '这周末有空带它出来玩吗？我知道一个很棒的宠物公园。', isMe: true, time: '9:43'),
      ],
      2: [
        const ChatMessage(id: 1, text: '你好！', isMe: true, time: '10:00'),
        const ChatMessage(id: 2, text: '你的狗狗太可爱了！', isMe: false, time: '10:01'),
      ],
      3: [
        const ChatMessage(id: 1, text: '关于那个建议...', isMe: false, time: '昨天'),
        const ChatMessage(id: 2, text: '谢谢你的建议！', isMe: true, time: '昨天'),
      ],
    };

const messageList = [
  MessageItem(
    id: 1,
    user: 'Bella',
    avatar: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&w=100&q=80',
    lastMessage: '嘿！想一起出来遛弯吗？',
    time: '2分钟前',
    unread: 2,
  ),
  MessageItem(
    id: 2,
    user: 'Max',
    avatar: 'https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?auto=format&fit=crop&w=100&q=80',
    lastMessage: '你的狗狗太可爱了！',
    time: '1小时前',
    unread: 0,
  ),
  MessageItem(
    id: 3,
    user: 'Luna',
    avatar: 'https://images.unsplash.com/photo-1513245543132-31f507417b26?auto=format&fit=crop&w=100&q=80',
    lastMessage: '谢谢你的建议！',
    time: '昨天',
    unread: 0,
  ),
];
