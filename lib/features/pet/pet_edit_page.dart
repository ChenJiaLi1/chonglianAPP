import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'pet_data.dart';

/// 编辑/新增宠物
class PetEditPage extends StatefulWidget {
  const PetEditPage({super.key, required this.id});

  final String id;

  @override
  State<PetEditPage> createState() => _PetEditPageState();
}

class _PetEditPageState extends State<PetEditPage> {
  late TextEditingController _nameCtrl;
  late TextEditingController _breedCtrl;
  late TextEditingController _weightCtrl;
  late TextEditingController _birthdayCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _tagCtrl;

  String _gender = 'male';
  bool _sterilized = false;
  List<String> _images = [];
  List<String> _tags = [];

  @override
  void initState() {
    super.initState();
    if (widget.id == 'new') {
      _nameCtrl = TextEditingController();
      _breedCtrl = TextEditingController();
      _weightCtrl = TextEditingController();
      _birthdayCtrl = TextEditingController();
      _descCtrl = TextEditingController();
      _tagCtrl = TextEditingController();
    } else {
      final pet = petDetails[widget.id] ?? petDetails['1']!;
      _nameCtrl = TextEditingController(text: pet.name);
      _breedCtrl = TextEditingController(text: pet.breed);
      _weightCtrl = TextEditingController(text: pet.weight);
      _birthdayCtrl = TextEditingController(text: pet.birthday);
      _descCtrl = TextEditingController(text: pet.description);
      _tagCtrl = TextEditingController();
      _gender = pet.gender;
      _sterilized = pet.sterilized;
      _images = List.from(pet.images);
      _tags = List.from(pet.tags);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _breedCtrl.dispose();
    _weightCtrl.dispose();
    _birthdayCtrl.dispose();
    _descCtrl.dispose();
    _tagCtrl.dispose();
    super.dispose();
  }

  void _save() {
    context.pop();
  }

  void _addTag() {
    final t = _tagCtrl.text.trim();
    if (t.isNotEmpty && !_tags.contains(t)) {
      setState(() {
        _tags.add(t);
        _tagCtrl.clear();
      });
    }
  }

  void _removeTag(String t) {
    setState(() => _tags.remove(t));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: Text(widget.id == 'new' ? '添加萌宠' : '编辑宠物资料', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('保存', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('宠物照片', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ..._images.asMap().entries.map((e) => _imageBox(e.value, e.key)),
                _addImageBox(),
              ],
            ),
            const SizedBox(height: 24),
            _formCard([
              _input('名字', _nameCtrl, '宠物的名字'),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _input('品种', _breedCtrl, '例如：金毛')),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('性别', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() => _gender = 'male'),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 10),
                                    decoration: BoxDecoration(
                                      color: _gender == 'male' ? Colors.white : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                      boxShadow: _gender == 'male' ? [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 4)] : null,
                                    ),
                                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('♂', style: TextStyle(fontSize: 18, color: _gender == 'male' ? Colors.blue : AppColors.textSecondary)), const SizedBox(width: 4), Text('男孩', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: _gender == 'male' ? Colors.blue : AppColors.textSecondary))]),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() => _gender = 'female'),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 10),
                                    decoration: BoxDecoration(
                                      color: _gender == 'female' ? Colors.white : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                      boxShadow: _gender == 'female' ? [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 4)] : null,
                                    ),
                                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('♀', style: TextStyle(fontSize: 18, color: _gender == 'female' ? Colors.pink : AppColors.textSecondary)), const SizedBox(width: 4), Text('女孩', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: _gender == 'female' ? Colors.pink : AppColors.textSecondary))]),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _input('生日', _birthdayCtrl, '')),
                  const SizedBox(width: 16),
                  Expanded(child: _input('体重 (kg)', _weightCtrl, '0.0')),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('已绝育', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  Switch(
                    value: _sterilized,
                    onChanged: (v) => setState(() => _sterilized = v),
                    activeTrackColor: AppColors.primary.withValues(alpha: 0.5),
                    activeThumbColor: AppColors.primary,
                  ),
                ],
              ),
            ]),
            const SizedBox(height: 16),
            _formCard([
              _input('关于宠物', _descCtrl, '介绍一下你的宠物吧...', maxLines: 4),
            ]),
            const SizedBox(height: 16),
            _formCard([
              const Text('个性标签', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _tags.map((t) => Chip(
                  label: Text('#$t'),
                  deleteIcon: const Icon(Icons.close, size: 16),
                  onDeleted: () => _removeTag(t),
                  backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                )).toList(),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _tagCtrl,
                decoration: InputDecoration(
                  hintText: '输入标签并回车添加...',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
                onSubmitted: (_) => _addTag(),
              ),
            ]),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _formCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppRadius.medium), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }

  Widget _input(String label, TextEditingController ctrl, String hint, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
        const SizedBox(height: 6),
        TextField(
          controller: ctrl,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Colors.grey.shade50,
          ),
        ),
      ],
    );
  }

  Widget _imageBox(String url, int idx) {
    return SizedBox(
      width: 100,
      height: 100,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(imageUrl: url, fit: BoxFit.cover, errorWidget: (_, __, ___) => Container(color: Colors.grey.shade200)),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: GestureDetector(
              onTap: () => setState(() => _images.removeAt(idx)),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                child: const Icon(Icons.close, size: 14, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _addImageBox() {
    return GestureDetector(
      onTap: () {
        setState(() => _images.add('https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=800&q=80'));
      },
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_a_photo, color: AppColors.textSecondary),
            const SizedBox(height: 4),
            Text('添加', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
