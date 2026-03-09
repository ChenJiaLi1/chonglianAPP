/// 店铺相关 Mock 数据

class ServiceShopItem {
  const ServiceShopItem({
    required this.id,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.sold,
    required this.image,
  });
  final int id;
  final String name;
  final double price;
  final double originalPrice;
  final int sold;
  final String image;
}

class ShopCoupon {
  const ShopCoupon({required this.id, required this.title, required this.value, required this.condition, this.claimed = false});
  final int id;
  final String title;
  final int value;
  final String condition;
  final bool claimed;
}

class ShopReview {
  const ShopReview({
    required this.id,
    required this.user,
    required this.rating,
    required this.date,
    required this.content,
    this.images = const [],
  });
  final int id;
  final String user;
  final int rating;
  final String date;
  final String content;
  final List<String> images;
}

class ServiceShopData {
  const ServiceShopData({
    required this.id,
    required this.name,
    required this.rating,
    required this.reviews,
    required this.perCapita,
    required this.tags,
    required this.image,
    required this.address,
    required this.distance,
    required this.phone,
    required this.hours,
    required this.announcement,
    required this.facilities,
    required this.coupons,
    required this.services,
    required this.reviewList,
  });
  final int id;
  final String name;
  final double rating;
  final int reviews;
  final int perCapita;
  final List<String> tags;
  final String image;
  final String address;
  final String distance;
  final String phone;
  final String hours;
  final String announcement;
  final List<String> facilities;
  final List<ShopCoupon> coupons;
  final List<ServiceShopItem> services;
  final List<ShopReview> reviewList;
}

const serviceShopData = ServiceShopData(
  id: 1,
  name: '快乐爪爪洗护中心 (三里屯店)',
  rating: 4.8,
  reviews: 1245,
  perCapita: 158,
  tags: ['洗护美容', '宠物寄养', '活体售卖'],
  image: 'https://images.unsplash.com/photo-1516734212186-a967f81ad0d7?auto=format&fit=crop&w=800&q=80',
  address: '朝阳区三里屯 SOHO 2号楼 B1-205',
  distance: '1.2km',
  phone: '010-12345678',
  hours: '周一至周日 09:00-21:00',
  announcement: '新店开业，洗护套餐全场8折！',
  facilities: ['免费WiFi', '免费停车', '休息区', '监控开放'],
  coupons: [
    ShopCoupon(id: 1, title: '洗护代金券', value: 20, condition: '满100可用'),
    ShopCoupon(id: 2, title: '新客专享', value: 50, condition: '满200可用'),
  ],
  services: [
    ServiceShopItem(id: 101, name: '精致洗护套餐（小型犬）', price: 128, originalPrice: 168, sold: 500, image: 'https://images.unsplash.com/photo-1548199973-03cce0bbc87b?auto=format&fit=crop&w=200&q=80'),
    ServiceShopItem(id: 102, name: '日式精修造型', price: 268, originalPrice: 328, sold: 200, image: 'https://images.unsplash.com/photo-1591852662589-3253e9734529?auto=format&fit=crop&w=200&q=80'),
    ServiceShopItem(id: 103, name: '猫咪洗澡+去油', price: 158, originalPrice: 198, sold: 300, image: 'https://images.unsplash.com/photo-1533738363-b7f9aef128ce?auto=format&fit=crop&w=200&q=80'),
  ],
  reviewList: [
    ShopReview(id: 1, user: '爱宠达人', rating: 5, date: '2023-10-15', content: '服务特别好，美容师很有耐心，剪出来的造型很可爱！', images: ['https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?auto=format&fit=crop&w=200&q=80']),
    ShopReview(id: 2, user: '铲屎官小王', rating: 4, date: '2023-10-12', content: '环境不错，就是周末人有点多，建议提前预约。'),
    ShopReview(id: 3, user: 'Momo', rating: 5, date: '2023-10-10', content: '洗得很干净，香香的，猫咪也不抗拒。', images: ['https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=200&q=80']),
  ],
);

class ProductShopItem {
  const ProductShopItem({
    required this.id,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.sold,
    required this.image,
    this.isNew = false,
  });
  final int id;
  final String name;
  final double price;
  final double originalPrice;
  final int sold;
  final String image;
  final bool isNew;
}

class ProductShopData {
  const ProductShopData({
    required this.id,
    required this.name,
    required this.logo,
    required this.banner,
    required this.followers,
    required this.rating,
    required this.tags,
    required this.categories,
    required this.products,
    required this.coupons,
  });
  final int id;
  final String name;
  final String logo;
  final String banner;
  final String followers;
  final double rating;
  final List<String> tags;
  final List<Map<String, dynamic>> categories;
  final List<ProductShopItem> products;
  final List<Map<String, dynamic>> coupons;
}

const productShopData = ProductShopData(
  id: 2,
  name: 'Orijen 渴望官方旗舰店',
  logo: 'https://images.unsplash.com/photo-1599305445671-ac291c95aaa9?auto=format&fit=crop&w=200&q=80',
  banner: 'https://images.unsplash.com/photo-1589924691195-41432c84c161?auto=format&fit=crop&w=800&q=80',
  followers: '23.5万',
  rating: 4.9,
  tags: ['品牌直营', '极速发货', '正品保障'],
  categories: [
    {'id': 1, 'name': '主粮', 'count': 45},
    {'id': 2, 'name': '零食', 'count': 32},
    {'id': 3, 'name': '保健', 'count': 18},
    {'id': 4, 'name': '用品', 'count': 56},
    {'id': 5, 'name': '玩具', 'count': 24},
  ],
  products: [
    ProductShopItem(id: 201, name: 'Orijen 渴望六种鱼猫粮 5.4kg', price: 688, originalPrice: 799, sold: 2300, image: 'https://images.unsplash.com/photo-1589924691195-41432c84c161?auto=format&fit=crop&w=400&q=80'),
    ProductShopItem(id: 202, name: 'Orijen 渴望原味鸡肉猫粮 5.4kg', price: 658, originalPrice: 769, sold: 1800, image: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=400&q=80', isNew: true),
    ProductShopItem(id: 203, name: 'Orijen 渴望冻干鸡肉零食 42.5g', price: 58, originalPrice: 68, sold: 5000, image: 'https://images.unsplash.com/photo-1535591273668-578e31182c4f?auto=format&fit=crop&w=400&q=80'),
    ProductShopItem(id: 204, name: 'Orijen 渴望成犬粮 11.4kg', price: 888, originalPrice: 999, sold: 1200, image: 'https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?auto=format&fit=crop&w=400&q=80'),
  ],
  coupons: [
    {'value': 50, 'condition': '满499可用'},
    {'value': 100, 'condition': '满999可用'},
  ],
);
