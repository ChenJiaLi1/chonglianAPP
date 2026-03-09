/// 匹配页 Mock 数据

class MatchPetCard {
  const MatchPetCard({
    required this.id,
    required this.species,
    required this.name,
    required this.age,
    required this.gender,
    required this.breed,
    required this.distance,
    required this.image,
    required this.tags,
    this.verified = false,
  });

  final int id;
  final String species;
  final String name;
  final String age;
  final String gender;
  final String breed;
  final String distance;
  final String image;
  final List<String> tags;
  final bool verified;
}

class MatchPersonCard {
  const MatchPersonCard({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.role,
    required this.distance,
    required this.image,
    this.petImage,
    this.petName,
    required this.tags,
    this.verified = false,
  });

  final int id;
  final String name;
  final String age;
  final String gender;
  final String role;
  final String distance;
  final String image;
  final String? petImage;
  final String? petName;
  final List<String> tags;
  final bool verified;
}

const mockPets = [
  MatchPetCard(
    id: 1,
    species: 'dog',
    name: 'Bella',
    age: '2岁',
    gender: 'female',
    breed: '金毛',
    distance: '1.2km',
    image: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&w=800&q=80',
    tags: ['友善', '活泼', '已免疫'],
    verified: true,
  ),
  MatchPetCard(
    id: 2,
    species: 'dog',
    name: 'Max',
    age: '1岁',
    gender: 'male',
    breed: '法斗',
    distance: '500m',
    image: 'https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?auto=format&fit=crop&w=800&q=80',
    tags: ['精力充沛', '粘人'],
    verified: false,
  ),
  MatchPetCard(
    id: 3,
    species: 'cat',
    name: 'Luna',
    age: '3岁',
    gender: 'female',
    breed: '暹罗猫',
    distance: '2.5km',
    image: 'https://images.unsplash.com/photo-1513245543132-31f507417b26?auto=format&fit=crop&w=800&q=80',
    tags: ['独立', '安静'],
    verified: true,
  ),
  MatchPetCard(
    id: 4,
    species: 'dog',
    name: 'Charlie',
    age: '5岁',
    gender: 'male',
    breed: '拉布拉多',
    distance: '8.0km',
    image: 'https://images.unsplash.com/photo-1587300003388-59208cc962cb?auto=format&fit=crop&w=800&q=80',
    tags: ['忠诚', '护卫'],
    verified: true,
  ),
];

const mockPeople = [
  MatchPersonCard(
    id: 101,
    name: 'Sarah',
    age: '24岁',
    gender: 'female',
    role: '铲屎官',
    distance: '0.8km',
    image: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=800&q=80',
    petImage: 'https://images.unsplash.com/photo-1517849845537-4d257902454a?auto=format&fit=crop&w=200&q=80',
    petName: 'Coco',
    tags: ['周末遛狗', '摄影', '咖啡控'],
    verified: true,
  ),
  MatchPersonCard(
    id: 102,
    name: 'Mike',
    age: '28岁',
    gender: 'male',
    role: '训犬师',
    distance: '2.1km',
    image: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=800&q=80',
    petImage: 'https://images.unsplash.com/photo-1537151608828-ea2b11777ee8?auto=format&fit=crop&w=200&q=80',
    petName: 'Rocky',
    tags: ['飞盘狗', '户外徒步', '专业训练'],
    verified: true,
  ),
];

const myPets = [
  (id: 1, name: '旺财', image: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&w=150&q=80'),
  (id: 2, name: '咪咪', image: 'https://images.unsplash.com/photo-1513245543132-31f507417b26?auto=format&fit=crop&w=150&q=80'),
];

const userAvatar = 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&w=100&q=80';
