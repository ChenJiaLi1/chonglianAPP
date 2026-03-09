/// 发现页 Mock 数据

class FeedItem {
  const FeedItem({
    required this.id,
    required this.title,
    required this.image,
    required this.likes,
    required this.comments,
    required this.shares,
    required this.userName,
    required this.userAvatar,
    required this.tags,
    this.distance = 0,
    this.timestamp = 0,
    this.music = 'Original Audio',
    this.isVideo = false,
    this.heightRatio = 1.0,
    this.localImagePath,
  });

  final int id;
  final String title;
  final String image;
  final int likes;
  final int comments;
  final int shares;
  final String userName;
  final String userAvatar;
  final List<String> tags;
  final double distance;
  final int timestamp;
  final String music;
  final bool isVideo;
  final double heightRatio;
  final String? localImagePath;

  bool get isLocalImage => localImagePath != null && localImagePath!.isNotEmpty;
}

int _nextFeedId = 1000;
int get nextFeedId => _nextFeedId++;

final List<FeedItem> userCreatedFeedItems = [];

void addUserFeedItem(FeedItem item) {
  userCreatedFeedItems.add(item);
}

List<FeedItem> get allFeedItems => [...feedItems, ...userCreatedFeedItems];

const feedItems = [
  FeedItem(
    id: 1,
    title: '我家猫咪超爱这个新玩具！',
    image: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=800&q=80',
    likes: 124,
    comments: 18,
    shares: 5,
    userName: 'Sarah',
    userAvatar: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=100&q=80',
    tags: ['#晒晒你的猫', '#萌宠趣事'],
    distance: 1.2,
    timestamp: 1715410000000,
    music: 'Sarah的原声 - 喵喵叫',
    isVideo: true,
    heightRatio: 1.3,
  ),
  FeedItem(
    id: 2,
    title: '公园晨练打卡',
    image: 'https://images.unsplash.com/photo-1548199973-03cce0bbc87b?auto=format&fit=crop&w=800&q=80',
    likes: 89,
    comments: 12,
    shares: 2,
    userName: 'Mike',
    userAvatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=100&q=80',
    tags: ['#狗狗日常', '#训练技巧'],
    distance: 0.5,
    timestamp: 1715400000000,
    music: 'Happy Dog - Dog Music',
    isVideo: false,
    heightRatio: 1.0,
  ),
  FeedItem(
    id: 3,
    title: '小睡神上线',
    image: 'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&w=800&q=80',
    likes: 256,
    comments: 45,
    shares: 12,
    userName: 'Emily',
    userAvatar: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=100&q=80',
    tags: ['#晒晒你的猫', '#萌宠趣事'],
    distance: 3.0,
    timestamp: 1715420000000,
    music: 'Sleepy Cat - Lullaby',
    isVideo: true,
    heightRatio: 1.2,
  ),
  FeedItem(
    id: 4,
    title: '解锁新技能！',
    image: 'https://images.unsplash.com/photo-1587300003388-59208cc962cb?auto=format&fit=crop&w=800&q=80',
    likes: 45,
    comments: 8,
    shares: 1,
    userName: 'Alex',
    userAvatar: 'https://images.unsplash.com/photo-1599566150163-29194dcaad36?auto=format&fit=crop&w=100&q=80',
    tags: ['#训练技巧', '#狗狗日常'],
    distance: 5.0,
    timestamp: 1715300000000,
    music: 'Victory - Epic Sound',
    isVideo: true,
    heightRatio: 1.4,
  ),
];
