/// 宠物详情 Mock 数据

class PetDetail {
  const PetDetail({
    required this.id,
    required this.name,
    required this.breed,
    required this.age,
    required this.gender,
    required this.images,
    this.weight = '',
    this.birthday = '',
    this.sterilized = false,
    this.distance = '',
    this.owner,
    this.description = '',
    this.tags = const [],
  });
  final String id;
  final String name;
  final String breed;
  final String age;
  final String gender;
  final List<String> images;
  final String weight;
  final String birthday;
  final bool sterilized;
  final String distance;
  final PetOwner? owner;
  final String description;
  final List<String> tags;
}

class PetOwner {
  const PetOwner({required this.name, required this.avatar, this.verified = false});
  final String name;
  final String avatar;
  final bool verified;
}

final petDetails = {
  '1': PetDetail(
    id: '1',
    name: 'Mochi',
    breed: '英国短毛猫',
    age: '2岁',
    gender: 'female',
    weight: '4.5kg',
    birthday: '2022-05-12',
    sterilized: true,
    distance: '1.2km',
    images: [
      'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=800&q=80',
      'https://images.unsplash.com/photo-1534361960057-19889db9621e?auto=format&fit=crop&w=800&q=80',
      'https://images.unsplash.com/photo-1599566150163-29194dcaad36?auto=format&fit=crop&w=800&q=80',
    ],
    owner: PetOwner(name: 'Sarah', avatar: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=100&q=80', verified: true),
    description: 'Mochi 是一只超级可爱的英短，喜欢睡觉和晒太阳！她性格温顺，和其他猫咪相处得很好。',
    tags: ['友善', '慵懒', '已免疫'],
  ),
  '2': PetDetail(
    id: '2',
    name: 'Buster',
    breed: '金毛寻回犬',
    age: '4岁',
    gender: 'male',
    weight: '24kg',
    birthday: '2020-03-08',
    sterilized: true,
    distance: '0.8km',
    images: [
      'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&w=800&q=80',
      'https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?auto=format&fit=crop&w=800&q=80',
    ],
    owner: PetOwner(name: 'Mike', avatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=100&q=80', verified: true),
    description: 'Buster 是一只超级友好的金毛，喜欢游泳和玩丢球！他和其他狗狗相处得很好，也喜欢亲近人。想找小伙伴一起去公园玩！',
    tags: ['友善', '活泼', '已免疫', '游泳健将'],
  ),
};
