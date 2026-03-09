import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'services_data.dart';

/// 服务下单页
class ServiceCheckoutPage extends StatefulWidget {
  const ServiceCheckoutPage({super.key, this.extra});

  final Map<String, dynamic>? extra;

  @override
  State<ServiceCheckoutPage> createState() => _ServiceCheckoutPageState();
}

class _ServiceCheckoutPageState extends State<ServiceCheckoutPage> {
  late Map<String, dynamic> _orderInfo;
  int _quantity = 1;
  String _phone = '138****8888';

  @override
  void initState() {
    super.initState();
    _orderInfo = widget.extra ?? _fallbackOrderInfo;
  }

  Map<String, dynamic> get _fallbackOrderInfo {
    final s = services.first;
    return {
      'id': s.id,
      'name': s.name,
      'deal': s.deal,
      'image': s.image,
      'price': _parsePriceFromDeal(s.deal),
    };
  }

  double _parsePriceFromDeal(String deal) {
    final match = RegExp(r'¥(\d+)').firstMatch(deal);
    if (match != null) return double.tryParse(match.group(1) ?? '0') ?? 0;
    return 0;
  }

  double get _price {
    final p = _orderInfo['price'];
    if (p is num) return p.toDouble();
    if (p == null && _orderInfo['deal'] != null) {
      return _parsePriceFromDeal(_orderInfo['deal'].toString());
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final totalAmount = _price * _quantity;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: const Text('提交订单', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 140),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildServiceCard(),
            const SizedBox(height: 16),
            _buildPhoneCard(),
            const SizedBox(height: 16),
            _buildDiscountCard(),
            const SizedBox(height: 16),
            _buildPaymentCard(),
            const SizedBox(height: 24),
            Text('• 随时退：未消费订单支持随时申请退款', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
            const SizedBox(height: 4),
            Text('• 过期退：团购券过期未消费自动退款', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + MediaQuery.of(context).padding.bottom),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, -4))],
        ),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('待支付:', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    const Text('¥', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
                    Text(totalAmount.toStringAsFixed(0), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ],
                ),
              ],
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () => _submitOrder(totalAmount),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
              ),
              child: const Text('提交订单'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard() {
    final name = _orderInfo['name']?.toString() ?? '';
    final deal = _orderInfo['deal']?.toString() ?? '';
    final image = _orderInfo['image']?.toString() ?? '';
    final originalPrice = _orderInfo['originalPrice'];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.store_outlined, size: 18, color: Colors.grey.shade600),
              const SizedBox(width: 8),
              Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const Divider(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: image,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(deal, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold), maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        const Text('¥', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
                        Text('${_price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primary)),
                        if (originalPrice != null) ...[
                          const SizedBox(width: 8),
                          Text('¥$originalPrice', style: TextStyle(fontSize: 12, color: Colors.grey.shade500, decoration: TextDecoration.lineThrough)),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('购买数量', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(999)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => _quantity = (_quantity - 1).clamp(1, 99)),
                      child: Icon(Icons.remove, size: 20, color: _quantity <= 1 ? Colors.grey : Colors.grey.shade700),
                    ),
                    SizedBox(width: 28, child: Center(child: Text('$_quantity', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)))),
                    GestureDetector(
                      onTap: () => setState(() => _quantity++),
                      child: Icon(Icons.add, size: 20, color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.phone_outlined, size: 20, color: Colors.grey.shade600),
                  const SizedBox(width: 8),
                  const Text('预留手机号', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                ],
              ),
              Row(
                children: [
                  Text(_phone, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                  TextButton(
                    onPressed: () {},
                    child: const Text('修改', style: TextStyle(fontSize: 12, color: Colors.blue)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(8)),
            child: Text('购买成功后将发送券码至该手机号，请注意查收。', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscountCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.confirmation_number_outlined, size: 20, color: Colors.grey.shade600),
              const SizedBox(width: 8),
              Text('抵扣券', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
            ],
          ),
          Row(
            children: [
              Text('暂无可用', style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
              Icon(Icons.chevron_right, size: 20, color: Colors.grey.shade400),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Icon(Icons.account_balance_wallet, size: 20, color: Colors.green.shade600),
          const SizedBox(width: 12),
          const Text('微信支付', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
          const Spacer(),
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primary, border: Border.all(color: AppColors.primary)),
            child: const Icon(Icons.check, size: 14, color: Colors.white),
          ),
        ],
      ),
    );
  }

  void _submitOrder(double finalAmount) {
    final orderId = 'SVC-${DateTime.now().millisecondsSinceEpoch}';
    final serviceName = _orderInfo['name']?.toString() ?? '';
    final dealName = _orderInfo['deal']?.toString() ?? '';

    context.push('/app/service-order-result', extra: {
      'success': true,
      'amount': finalAmount,
      'orderId': orderId,
      'serviceName': serviceName,
      'dealName': dealName,
      'quantity': _quantity,
    });
  }
}
