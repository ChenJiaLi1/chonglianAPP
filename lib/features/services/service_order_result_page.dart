import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';

/// 服务下单结果页
class ServiceOrderResultPage extends StatelessWidget {
  const ServiceOrderResultPage({super.key, this.extra});

  final Map<String, dynamic>? extra;

  @override
  Widget build(BuildContext context) {
    final success = extra?['success'] as bool? ?? true;
    final amount = (extra?['amount'] as num?)?.toDouble();
    final orderId = extra?['orderId'] as String?;
    final serviceName = extra?['serviceName'] as String?;
    final dealName = extra?['dealName'] as String?;
    final quantity = extra?['quantity'] as int? ?? 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 40),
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
                if (serviceName != null) ...[
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(serviceName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        if (dealName != null) ...[
                          const SizedBox(height: 4),
                          Text('$dealName x$quantity', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                        ],
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                          ),
                          child: Column(
                            children: [
                              Icon(Icons.qr_code_2, size: 80, color: Colors.grey.shade700),
                              const SizedBox(height: 8),
                              Text('请向商家出示此二维码核销', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                              const SizedBox(height: 8),
                              Text('8839 2018 4452', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 4, color: Colors.grey.shade800)),
                            ],
                          ),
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
                  onPressed: () => context.go('/app/profile/appointments'),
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
