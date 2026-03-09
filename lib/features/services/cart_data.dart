import 'package:flutter/foundation.dart';

/// 购物车商品项
class CartItem {
  CartItem({
    required this.id,
    required this.name,
    required this.spec,
    required this.price,
    required this.quantity,
    required this.image,
    this.checked = true,
    required this.productId,
    required this.shopId,
    required this.shopName,
  });
  final int id;
  final String name;
  final String spec;
  final double price;
  int quantity;
  final String image;
  bool checked;
  final int productId;
  final int shopId;
  final String shopName;
}

/// 按店铺分组的购物车
class CartShop {
  CartShop({required this.shopId, required this.shopName, required this.items});
  final int shopId;
  final String shopName;
  final List<CartItem> items;
}

/// 收货地址
class ShippingAddress {
  const ShippingAddress({
    required this.id,
    required this.name,
    required this.phone,
    required this.tag,
    required this.address,
    this.region = '',
    this.isDefault = false,
  });
  final int id;
  final String name;
  final String phone;
  final String tag;
  final String address;
  final String region;
  final bool isDefault;
}

/// 购物车与地址状态（单例，便于跨页共享）
class CartState extends ChangeNotifier {
  CartState._();
  static final CartState _instance = CartState._();
  static CartState get instance => _instance;

  final List<CartItem> _items = [
    CartItem(
      id: 1001,
      name: '全价猫粮 10kg',
      spec: '成猫专用',
      price: 328,
      quantity: 1,
      image: 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?auto=format&fit=crop&w=200&q=80',
      checked: true,
      productId: 201,
      shopId: 101,
      shopName: '快乐爪爪自营店',
    ),
    CartItem(
      id: 1002,
      name: '猫咪冻干零食',
      spec: '鸡肉味 500g',
      price: 45,
      quantity: 2,
      image: 'https://images.unsplash.com/photo-1623366302587-bdbd9a1f9c15?auto=format&fit=crop&w=200&q=80',
      checked: false,
      productId: 202,
      shopId: 101,
      shopName: '快乐爪爪自营店',
    ),
    CartItem(
      id: 2001,
      name: '豪华猫爬架',
      spec: '1.8米高/剑麻',
      price: 299,
      quantity: 1,
      image: 'https://images.unsplash.com/photo-1545249390-6bdfa286032f?auto=format&fit=crop&w=200&q=80',
      checked: true,
      productId: 204,
      shopId: 102,
      shopName: '萌宠用品专营',
    ),
  ];
  final List<ShippingAddress> _addresses = [
    const ShippingAddress(
      id: 1,
      name: '张三',
      phone: '138****8888',
      tag: '家',
      address: '北京市朝阳区三里屯SOHO 2号楼 B1-205',
      isDefault: true,
    ),
    const ShippingAddress(
      id: 2,
      name: '李四',
      phone: '139****9999',
      tag: '公司',
      address: '北京市海淀区中关村软件园一期',
      isDefault: false,
    ),
  ];

  List<CartItem> get items => List.unmodifiable(_items);
  List<ShippingAddress> get addresses => List.unmodifiable(_addresses);

  /// 按店铺分组
  List<CartShop> get shops {
    final Map<int, List<CartItem>> map = {};
    for (final item in _items) {
      map.putIfAbsent(item.shopId, () => []).add(item);
    }
    return map.entries.map((e) {
      final first = e.value.first;
      return CartShop(shopId: e.key, shopName: first.shopName, items: e.value);
    }).toList();
  }

  double get totalAmount {
    double sum = 0;
    for (final item in _items) {
      if (item.checked) sum += item.price * item.quantity;
    }
    return sum;
  }

  int get checkedCount {
    int c = 0;
    for (final item in _items) {
      if (item.checked) c += item.quantity;
    }
    return c;
  }

  bool get isAllChecked =>
      _items.isNotEmpty && _items.every((i) => i.checked);

  ShippingAddress? get defaultAddress {
    for (final a in _addresses) {
      if (a.isDefault) return a;
    }
    return _addresses.isNotEmpty ? _addresses.first : null;
  }

  void addItem(CartItem item) {
    final existing = _items.where((i) =>
        i.productId == item.productId && i.spec == item.spec).toList();
    if (existing.isNotEmpty) {
      existing.first.quantity += item.quantity;
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  void toggleItemCheck(int shopId, int itemId) {
    for (final item in _items) {
      if (item.shopId == shopId && item.id == itemId) {
        item.checked = !item.checked;
        break;
      }
    }
    notifyListeners();
  }

  void toggleShopCheck(int shopId) {
    final shopItems = _items.where((i) => i.shopId == shopId).toList();
    if (shopItems.isEmpty) return;
    final allChecked = shopItems.every((i) => i.checked);
    for (final item in shopItems) {
      item.checked = !allChecked;
    }
    notifyListeners();
  }

  void toggleAllCheck() {
    final target = !isAllChecked;
    for (final item in _items) {
      item.checked = target;
    }
    notifyListeners();
  }

  void updateQuantity(int shopId, int itemId, int delta) {
    for (final item in _items) {
      if (item.shopId == shopId && item.id == itemId) {
        item.quantity = (item.quantity + delta).clamp(1, 99);
        break;
      }
    }
    notifyListeners();
  }

  void removeChecked() {
    _items.removeWhere((i) => i.checked);
    notifyListeners();
  }

  List<CartItem> get checkedItems => _items.where((i) => i.checked).toList();

  int get _nextAddressId =>
      _addresses.isEmpty ? 1 : (_addresses.map((a) => a.id).reduce((a, b) => a > b ? a : b) + 1);

  /// 地址 CRUD
  void addAddress(ShippingAddress addr) {
    if (addr.isDefault) {
      for (int i = 0; i < _addresses.length; i++) {
        final a = _addresses[i];
        _addresses[i] = ShippingAddress(
          id: a.id,
          name: a.name,
          phone: a.phone,
          tag: a.tag,
          address: a.address,
          isDefault: false,
        );
      }
    }
    final id = addr.id <= 0 ? _nextAddressId : addr.id;
    _addresses.add(ShippingAddress(
      id: id,
      name: addr.name,
      phone: addr.phone,
      tag: addr.tag,
      address: addr.address,
      isDefault: addr.isDefault,
    ));
    notifyListeners();
  }

  void updateAddress(int id, ShippingAddress addr) {
    final idx = _addresses.indexWhere((a) => a.id == id);
    if (idx < 0) return;
    if (addr.isDefault) {
      for (int i = 0; i < _addresses.length; i++) {
        if (i != idx) {
          _addresses[i] = ShippingAddress(
            id: _addresses[i].id,
            name: _addresses[i].name,
            phone: _addresses[i].phone,
            tag: _addresses[i].tag,
            address: _addresses[i].address,
            isDefault: false,
          );
        }
      }
    }
    _addresses[idx] = addr;
    notifyListeners();
  }

  void deleteAddress(int id) {
    _addresses.removeWhere((a) => a.id == id);
    notifyListeners();
  }

  void setDefaultAddress(int id) {
    for (int i = 0; i < _addresses.length; i++) {
      final a = _addresses[i];
      _addresses[i] = ShippingAddress(
        id: a.id,
        name: a.name,
        phone: a.phone,
        tag: a.tag,
        address: a.address,
        isDefault: a.id == id,
      );
    }
    notifyListeners();
  }

  ShippingAddress? getAddressById(int id) {
    try {
      return _addresses.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }

  /// 提交订单后清空已选商品
  void clearCheckedAfterOrder() {
    _items.removeWhere((i) => i.checked);
    notifyListeners();
  }
}
