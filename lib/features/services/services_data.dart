import 'package:flutter/material.dart';

/// 服务页 Mock 数据

class ServiceCategory {
  const ServiceCategory({required this.id, required this.name, required this.icon});
  final int id;
  final String name;
  final IconData icon;
}

class ServiceItem {
  const ServiceItem({
    required this.id,
    required this.name,
    required this.rating,
    required this.reviews,
    required this.distance,
    required this.image,
    required this.deal,
    required this.categoryId,
    required this.tags,
    this.address = '',
    this.phone = '',
    this.hours = '',
    this.description = '',
  });
  final int id;
  final String name;
  final double rating;
  final int reviews;
  final String distance;
  final String image;
  final String deal;
  final int categoryId;
  final List<String> tags;
  final String address;
  final String phone;
  final String hours;
  final String description;
}

class ShopCategory {
  const ShopCategory({required this.id, required this.name, required this.icon});
  final int id;
  final String name;
  final IconData icon;
}

class ProductItem {
  const ProductItem({
    required this.id,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.sales,
    required this.rating,
    required this.image,
    required this.tags,
    required this.categoryId,
    this.description = '',
    this.specs = const [],
  });
  final int id;
  final String name;
  final double price;
  final double originalPrice;
  final int sales;
  final double rating;
  final String image;
  final List<String> tags;
  final int categoryId;
  final String description;
  final List<String> specs;
}

const serviceCategories = [
  ServiceCategory(id: 1, name: '洗护', icon: Icons.bathtub_outlined),
  ServiceCategory(id: 2, name: '医疗', icon: Icons.medical_services_outlined),
  ServiceCategory(id: 3, name: '寄养', icon: Icons.hotel_outlined),
  ServiceCategory(id: 4, name: '摄影', icon: Icons.camera_alt_outlined),
  ServiceCategory(id: 5, name: '乐园', icon: Icons.park_outlined),
  ServiceCategory(id: 6, name: '训练', icon: Icons.fitness_center_outlined),
  ServiceCategory(id: 7, name: '殡葬', icon: Icons.grass_outlined),
  ServiceCategory(id: 8, name: '配种', icon: Icons.favorite_outline),
];

const services = [
  ServiceItem(
    id: 1,
    name: '快乐爪爪洗护',
    rating: 4.8,
    reviews: 124,
    distance: '1.2km',
    image: 'https://images.unsplash.com/photo-1516734212186-a967f81ad0d7?auto=format&fit=crop&w=800&q=80',
    deal: '全套洗护套餐 - ¥199',
    categoryId: 1,
    tags: ['接送', '24h'],
    address: '朝阳区三里屯 SOHO 2号楼 B1',
    phone: '010-12345678',
    hours: '09:00 - 21:00',
    description: '我们提供最专业的宠物洗护服务，包括洗澡、美容、SPA等。所有美容师均持证上岗，使用进口洗护产品，给您的爱宠最贴心的呵护。',
  ),
  ServiceItem(
    id: 2,
    name: '城市宠物医院',
    rating: 4.9,
    reviews: 89,
    distance: '0.8km',
    image: 'https://images.unsplash.com/photo-1628009368231-7bb7cfcb0def?auto=format&fit=crop&w=800&q=80',
    deal: '首次检查半价',
    categoryId: 2,
    tags: ['24h', '急诊'],
    address: '海淀区中关村大街 15号',
    phone: '010-87654321',
    hours: '24小时营业',
    description: '全科宠物医院，拥有先进的医疗设备和经验丰富的兽医团队。提供疫苗接种、绝育手术、内科诊疗、急诊救治等服务。',
  ),
  ServiceItem(
    id: 3,
    name: '宠物乐园酒店',
    rating: 4.7,
    reviews: 56,
    distance: '3.5km',
    image: 'https://images.unsplash.com/photo-1541599540903-216a46ca1dc0?auto=format&fit=crop&w=800&q=80',
    deal: '周末寄养特惠',
    categoryId: 3,
    tags: ['接送', '监控'],
    address: '顺义区后沙峪罗马湖畔',
    phone: '010-11223344',
    hours: '08:00 - 22:00',
    description: '五星级宠物寄养酒店，拥有超大户外草坪和独立空调房。24小时监控，专人陪玩，让您的爱宠在您外出期间也能享受假期。',
  ),
  ServiceItem(
    id: 4,
    name: '爱宠摄影工作室',
    rating: 4.9,
    reviews: 210,
    distance: '5.0km',
    image: 'https://images.unsplash.com/photo-1548199973-03cce0bbc87b?auto=format&fit=crop&w=200&q=80',
    deal: '亲子写真套餐8折',
    categoryId: 4,
    tags: ['上门'],
  ),
  ServiceItem(
    id: 5,
    name: '狗狗训练营',
    rating: 4.6,
    reviews: 45,
    distance: '12km',
    image: 'https://images.unsplash.com/photo-1587300003388-59208cc962cb?auto=format&fit=crop&w=200&q=80',
    deal: '行为纠正课程体验',
    categoryId: 6,
    tags: ['寄养'],
  ),
];

const shopCategories = [
  ShopCategory(id: 101, name: '主粮', icon: Icons.pets),
  ShopCategory(id: 102, name: '零食', icon: Icons.cookie_outlined),
  ShopCategory(id: 103, name: '玩具', icon: Icons.sports_esports_outlined),
  ShopCategory(id: 104, name: '清洁', icon: Icons.cleaning_services_outlined),
  ShopCategory(id: 105, name: '保健', icon: Icons.medication_outlined),
  ShopCategory(id: 106, name: '窝垫', icon: Icons.bed_outlined),
  ShopCategory(id: 107, name: '出行', icon: Icons.backpack_outlined),
  ShopCategory(id: 108, name: '服饰', icon: Icons.checkroom_outlined),
];

const products = [
  ProductItem(
    id: 201,
    name: 'Orijen 渴望六种鱼猫粮 5.4kg',
    price: 688,
    originalPrice: 799,
    sales: 2300,
    rating: 4.9,
    image: 'https://images.unsplash.com/photo-1589924691195-41432c84c161?auto=format&fit=crop&w=800&q=80',
    tags: ['自营', '次日达'],
    categoryId: 101,
    description: '加拿大原装进口，富含多种深海鱼类蛋白，无谷配方，适合全阶段猫咪。美毛护肤，增强免疫力。',
    specs: ['5.4kg', '1.8kg'],
  ),
  ProductItem(
    id: 202,
    name: 'ZiwiPeak 巅峰风干牛肉狗粮',
    price: 358,
    originalPrice: 399,
    sales: 1200,
    rating: 4.8,
    image: 'https://images.unsplash.com/photo-1568640347023-a616a30bc3bd?auto=format&fit=crop&w=800&q=80',
    tags: ['进口', '包邮'],
    categoryId: 101,
    description: '新西兰进口，96%高含肉量，低温风干工艺保留营养。适合挑食狗狗，改善泪痕。',
    specs: ['1kg', '2.5kg', '454g'],
  ),
  ProductItem(
    id: 203,
    name: '耐咬磨牙棒 鸡肉味',
    price: 29.9,
    originalPrice: 45,
    sales: 5600,
    rating: 4.7,
    image: 'https://images.unsplash.com/photo-1582798358481-d199fb7347bb?auto=format&fit=crop&w=300&q=80',
    tags: ['买一送一'],
    categoryId: 102,
    specs: ['单盒', '三盒装'],
  ),
  ProductItem(
    id: 204,
    name: '自动逗猫球 智能避障',
    price: 89,
    originalPrice: 129,
    sales: 890,
    rating: 4.6,
    image: 'https://images.unsplash.com/photo-1545249390-6bdfa286032f?auto=format&fit=crop&w=300&q=80',
    tags: ['新品'],
    categoryId: 103,
  ),
  ProductItem(
    id: 205,
    name: '宠物除臭喷雾 500ml',
    price: 39,
    originalPrice: 59,
    sales: 3400,
    rating: 4.8,
    image: 'https://images.unsplash.com/photo-1603064752734-4c48eff53d05?auto=format&fit=crop&w=300&q=80',
    tags: ['家庭装'],
    categoryId: 104,
  ),
  ProductItem(
    id: 206,
    name: '舒适透气宠物背包',
    price: 158,
    originalPrice: 199,
    sales: 450,
    rating: 4.9,
    image: 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?auto=format&fit=crop&w=300&q=80',
    tags: ['出行必备'],
    categoryId: 107,
  ),
];
