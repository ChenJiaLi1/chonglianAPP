/// 个人中心 Mock 数据

class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    required this.avatar,
    required this.bio,
    this.cover = '',
    this.photos = const [],
    this.tags = const [],
    this.location = '',
    this.age = 0,
    this.gender = '',
  });
  final String id;
  final String name;
  final String avatar;
  final String bio;
  final String cover;
  final List<String> photos;
  final List<String> tags;
  final String location;
  final int age;
  final String gender;
}

const defaultProfile = UserProfile(
  id: '8839201',
  name: 'Bella',
  avatar: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&w=400&q=80',
  cover: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&w=800&q=80',
  bio: '热爱生活，喜欢旅行和摄影。寻找志同道合的朋友。',
  photos: [
    'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&w=400&q=80',
    'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=400&q=80',
    'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?auto=format&fit=crop&w=400&q=80',
  ],
  tags: ['旅行', '摄影', '美食', '电影'],
  location: '上海',
  age: 24,
  gender: 'female',
);

class MyPost {
  const MyPost({required this.id, required this.title, required this.image, required this.likes, this.heightRatio = 1.0});
  final int id;
  final String title;
  final String image;
  final int likes;
  final double heightRatio;
}

const myPosts = [
  MyPost(id: 101, title: '周末的快乐时光 ✨', image: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=800&q=80', likes: 42, heightRatio: 1.2),
  MyPost(id: 102, title: '新买的玩具', image: 'https://images.unsplash.com/photo-1587300003388-59208cc962cb?auto=format&fit=crop&w=800&q=80', likes: 28, heightRatio: 0.8),
  MyPost(id: 103, title: '公园散步偶遇', image: 'https://images.unsplash.com/photo-1548199973-03cce0bbc87b?auto=format&fit=crop&w=800&q=80', likes: 156, heightRatio: 1.0),
  MyPost(id: 104, title: '今日份可爱', image: 'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&w=800&q=80', likes: 89, heightRatio: 1.4),
];

class PetItem {
  const PetItem({required this.id, required this.name, required this.avatar, required this.breed, required this.age, required this.gender, this.bio = ''});
  final String id;
  final String name;
  final String avatar;
  final String breed;
  final int age;
  final String gender;
  final String bio;
}

const mockPets = [
  PetItem(id: '1', name: 'Mochi', avatar: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=300&q=80', breed: '英国短毛猫', age: 2, gender: 'female', bio: '一只爱睡觉的猫咪'),
  PetItem(id: '2', name: 'Buster', avatar: 'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&w=300&q=80', breed: '金毛寻回犬', age: 4, gender: 'male', bio: '喜欢玩接球！'),
];
