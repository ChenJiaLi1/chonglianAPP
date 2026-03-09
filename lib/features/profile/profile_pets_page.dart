import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'profile_data.dart';

/// 宠物档案
class ProfilePetsPage extends StatefulWidget {
  const ProfilePetsPage({super.key});

  @override
  State<ProfilePetsPage> createState() => _ProfilePetsPageState();
}

class _ProfilePetsPageState extends State<ProfilePetsPage> {
  List<PetItem> _pets = List.from(mockPets);
  bool _isVip = false;

  void _addPet() {
    if (_pets.length >= 3 && !_isVip) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('普通用户最多只能添加3个宠物，请升级VIP以添加更多！')),
      );
      return;
    }
    context.push('/app/pet/edit/new');
  }

  void _deletePet(String id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('确认删除'),
        content: const Text('确定要删除这个宠物档案吗？'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('取消')),
          TextButton(
              onPressed: () {
                setState(() => _pets.removeWhere((p) => p.id == id));
                Navigator.pop(ctx);
              },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('删除'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: const Text('宠物档案', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!_isVip)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF2c2c2c), Color(0xFF1a1a1a)]),
                  borderRadius: BorderRadius.circular(AppRadius.medium),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: AppColors.vipGold.withValues(alpha: 0.2), shape: BoxShape.circle),
                      child: Icon(Icons.workspace_premium, color: AppColors.vipGold),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('升级 VIP', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.vipGold)),
                          Text('解锁无限宠物档案位', style: TextStyle(fontSize: 12, color: AppColors.vipGold.withValues(alpha: 0.8))),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _isVip = true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: AppColors.vipGold, borderRadius: BorderRadius.circular(AppRadius.full)),
                        child: const Text('立即开通', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black)),
                      ),
                    ),
                  ],
                ),
              ),
            ..._pets.map((pet) => _buildPetCard(pet)),
            GestureDetector(
              onTap: _addPet,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: _pets.length >= 3 && !_isVip ? Colors.grey.shade300 : Colors.grey.shade400, width: 2, style: BorderStyle.solid),
                  borderRadius: BorderRadius.circular(AppRadius.medium),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: _pets.length >= 3 && !_isVip ? AppColors.textSecondary : AppColors.textPrimary),
                    const SizedBox(width: 8),
                    Text(
                      '添加宠物 (${_pets.length}/${_isVip ? '∞' : '3'})',
                      style: TextStyle(fontWeight: FontWeight.w500, color: _pets.length >= 3 && !_isVip ? AppColors.textSecondary : AppColors.textPrimary),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPetCard(PetItem pet) {
    return GestureDetector(
      onTap: () => context.push('/app/pet/${pet.id}', extra: {'isOwner': true}),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.medium),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundImage: CachedNetworkImageProvider(pet.avatar),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(pet.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: pet.gender == 'male' ? Colors.blue.shade100 : Colors.pink.shade100,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          pet.gender == 'male' ? Icons.male : Icons.female,
                          size: 14,
                          color: pet.gender == 'male' ? Colors.blue : Colors.pink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('${pet.breed} · ${pet.age}岁', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                ],
              ),
            ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_horiz),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 120),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              onSelected: (value) {
                if (value == 'edit') {
                  context.push('/app/pet/edit/${pet.id}');
                } else if (value == 'delete') {
                  _deletePet(pet.id);
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem<String>(value: 'edit', child: Text('编辑档案')),
                const PopupMenuItem<String>(value: 'delete', child: Text('删除宠物', style: TextStyle(color: Colors.red))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
