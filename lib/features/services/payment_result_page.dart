import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';

/// 支付结果页
class PaymentResultPage extends StatelessWidget {
  const PaymentResultPage({super.key, this.extra});

  final Map<String, dynamic>? extra;

  @override
  Widget build(BuildContext context) {
    final success = extra?['success'] as bool? ?? true;
    final amount = (extra?['amount'] as num?)?.toDouble();
    final orderId = extra?['orderId'] as String?;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: success ? Colors.green.shade100 : Colors.red.shade100,
                ),
                child: Icon(
                  success ? Icons.check_circle : Icons.cancel,
                  size: 56,
                  color: success ? Colors.green.shade600 : Colors.red.shade600,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                success ? '支付成功' : '支付失败',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              if (success && orderId != null) ...[
                const SizedBox(height: 24),
                Text('订单号: $orderId', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                if (amount != null) ...[
                  const SizedBox(height: 4),
                  Text.rich(
                    TextSpan(
                      text: '实付金额: ',
                      style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
                      children: [
                        TextSpan(
                          text: '¥${amount.toStringAsFixed(0)}',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.go('/app/profile/orders'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.receipt_long, size: 22),
                      SizedBox(width: 8),
                      Text('查看订单', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => context.go('/app/services'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textSecondary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.home_outlined, size: 22),
                      SizedBox(width: 8),
                      Text('返回首页', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
