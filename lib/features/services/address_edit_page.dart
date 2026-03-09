import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/toast.dart';
import 'cart_data.dart';

/// 新增/编辑地址
class AddressEditPage extends StatefulWidget {
  const AddressEditPage({super.key, this.id});

  final String? id;

  @override
  State<AddressEditPage> createState() => _AddressEditPageState();
}

class _AddressEditPageState extends State<AddressEditPage> {
  late bool _isEdit;
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _regionController;
  late TextEditingController _addressController;
  String _tag = '家';
  bool _isDefault = false;
  String? _nameError;
  String? _phoneError;
  String? _regionError;
  String? _addressError;

  @override
  void initState() {
    super.initState();
    _isEdit = widget.id != null && widget.id!.isNotEmpty && widget.id != 'new';
    ShippingAddress? existing;
    if (_isEdit && widget.id != null) {
      final id = int.tryParse(widget.id!);
      if (id != null) existing = CartState.instance.getAddressById(id);
    }

    _nameController = TextEditingController(text: existing?.name ?? '');
    _phoneController = TextEditingController(text: existing?.phone ?? '');
    _regionController = TextEditingController(text: existing?.region ?? '');
    _addressController = TextEditingController(text: existing?.address ?? '');
    _tag = existing?.tag ?? '家';
    _isDefault = existing?.isDefault ?? false;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _regionController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  static final _phoneRegex = RegExp(r'^1[3-9]\d{9}$');

  bool _validate() {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final region = _regionController.text.trim();
    final address = _addressController.text.trim();

    setState(() {
      _nameError = name.isEmpty ? '请填写收货人姓名' : null;
      _phoneError = phone.isEmpty ? '请填写手机号码' : (!_phoneRegex.hasMatch(phone) ? '请输入正确的11位手机号' : null);
      _regionError = region.isEmpty ? '请选择所在地区' : null;
      _addressError = address.isEmpty ? '请填写详细地址' : null;
    });
    return _nameError == null && _phoneError == null && _regionError == null && _addressError == null;
  }

  void _save() {
    if (!_validate()) {
      showToast(_nameError ?? _phoneError ?? _regionError ?? _addressError ?? '请填写完整信息', ToastType.error);
      return;
    }
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final region = _regionController.text.trim();
    final address = _addressController.text.trim();

    final state = CartState.instance;
    if (_isEdit && widget.id != null) {
      final id = int.tryParse(widget.id!);
      if (id != null) {
        state.updateAddress(id, ShippingAddress(
          id: id,
          name: name,
          phone: phone,
          region: region,
          tag: _tag,
          address: address,
          isDefault: _isDefault,
        ));
      }
      showToast('地址已更新', ToastType.success);
    } else {
      state.addAddress(ShippingAddress(
        id: 0,
        name: name,
        phone: phone,
        region: region,
        tag: _tag,
        address: address,
        isDefault: _isDefault,
      ));
      showToast('地址已添加', ToastType.success);
    }
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: Text(_isEdit ? '编辑地址' : '新增地址', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('保存', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 2))],
              ),
              child: Column(
                children: [
                  _buildField('收货人', _nameController, '请填写收货人姓名', error: _nameError),
                  _buildField('手机号码', _phoneController, '请填写11位手机号', keyboardType: TextInputType.phone, error: _phoneError),
                  _buildField('所在地区', _regionController, '省/市/区', error: _regionError),
                  _buildField('详细地址', _addressController, '街道、楼牌号等', maxLines: 3, error: _addressError),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 2))],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('标签', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                      Row(
                        children: ['家', '公司', '学校'].map((t) {
                          final selected = _tag == t;
                          return Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: GestureDetector(
                              onTap: () => setState(() => _tag = t),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: selected ? AppColors.primary : Colors.white,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: selected ? AppColors.primary : Colors.grey.shade300),
                                ),
                                child: Text(t, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: selected ? Colors.white : AppColors.textSecondary)),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                  const Divider(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('设为默认地址', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                          SizedBox(height: 4),
                          Text('每次下单时会默认使用该地址', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        ],
                      ),
                      Switch(
                        value: _isDefault,
                        onChanged: (v) => setState(() => _isDefault = v),
                                                                        activeTrackColor: AppColors.primary.withValues(alpha: 0.5),
                        thumbColor: MaterialStateProperty.all(AppColors.primary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller, String hint,
      {TextInputType? keyboardType, int maxLines = 1, String? error}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            children: [
              SizedBox(width: 80, child: Text(label, style: TextStyle(fontSize: 15, color: AppColors.textSecondary))),
              Expanded(
                child: TextField(
                  controller: controller,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: hint,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    isDense: true,
                    errorText: error,
                    errorStyle: const TextStyle(fontSize: 12, color: Color(0xFFEF4444)),
                  ),
                  keyboardType: keyboardType,
                  maxLines: maxLines,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
