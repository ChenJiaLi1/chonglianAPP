import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'match_data.dart';
import 'widgets/swipe_card.dart';
import 'widgets/exiting_card_overlay.dart';

/// 匹配页：找萌宠 / 找宠友 卡片滑动
class MatchPage extends StatefulWidget {
  const MatchPage({super.key});

  @override
  State<MatchPage> createState() => _MatchPageState();
}

class _MatchPageState extends State<MatchPage> {
  bool _isFilterOpen = false;
  bool _isPetSelectorOpen = false;
  String _mode = 'pet';
  int _selectedPetId = myPets.first.id;

  // 筛选
  int _petDistance = 50;
  String _petGender = 'all';
  String _petSpecies = 'all';
  List<String> _petAge = [];
  int _peopleDistance = 50;
  String _peopleGender = 'all';
  List<String> _peopleRoles = [];

  List<Object> _cards = List.from(mockPets);
  Object? _matchedItem;
  ({Object data, int direction, double startX})? _exitingCard;

  String get _currentAvatar {
    if (_mode == 'people') return userAvatar;
    final pet = myPets.firstWhere((p) => p.id == _selectedPetId);
    return pet.image;
  }

  List<Object> get _filteredData {
    if (_mode == 'pet') {
      return mockPets.where((item) {
        final dist = _parseDistance(item.distance);
        if (dist > _petDistance) return false;
        if (_petGender != 'all' && item.gender != _petGender) return false;
        if (_petSpecies != 'all' && item.species != _petSpecies) return false;
        if (_petAge.isNotEmpty) {
          final ageCat = _getAgeCategory(item.age);
          if (!_petAge.contains(ageCat)) return false;
        }
        return true;
      }).toList();
    } else {
      return mockPeople.where((item) {
        final dist = _parseDistance(item.distance);
        if (dist > _peopleDistance) return false;
        if (_peopleGender != 'all' && item.gender != _peopleGender) return false;
        if (_peopleRoles.isNotEmpty && !_peopleRoles.contains(item.role)) return false;
        return true;
      }).toList();
    }
  }

  double _parseDistance(String s) {
    if (s.contains('km')) return double.tryParse(s.replaceAll('km', '')) ?? 0;
    if (s.contains('m')) return (double.tryParse(s.replaceAll('m', '')) ?? 0) / 1000;
    return 0;
  }

  String _getAgeCategory(String ageStr) {
    final n = double.tryParse(ageStr.replaceAll(RegExp(r'[岁]'), '')) ?? 0;
    if (n <= 1) return '幼年';
    if (n <= 3) return '青年';
    if (n <= 7) return '成年';
    return '老年';
  }

  void _refreshCards() {
    setState(() => _cards = List.from(_filteredData));
  }

  @override
  void initState() {
    super.initState();
    _cards = List.from(_filteredData);
  }

  @override
  void didUpdateWidget(covariant MatchPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 模式或筛选变化时刷新
  }

  void _handleSwipe(String direction, double startOffsetX) {
    if (_cards.isEmpty) return;
    final current = _cards.first;
    final isMatch = direction == 'right' && Random().nextDouble() > 0.5;
    final dir = direction == 'right' ? 1 : -1;
    setState(() {
      if (isMatch) _matchedItem = current;
      _exitingCard = (data: current, direction: dir, startX: startOffsetX);
      _cards = _cards.sublist(1);
    });
  }

  void _onExitingComplete() {
    setState(() => _exitingCard = null);
  }

  void _applyFilters() {
    setState(() => _isFilterOpen = false);
    _refreshCards();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 主内容
        SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: Container(
                  color: AppColors.background,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      if (_cards.isEmpty) _buildEmptyState() else _buildCardStack(),
                      if (_exitingCard != null)
                        ExitingCardOverlay(
                        data: _exitingCard!.data,
                        direction: _exitingCard!.direction,
                        startOffsetX: _exitingCard!.startX,
                        onComplete: _onExitingComplete,
                      ),
                    ],
                  ),
                ),
              ),
              _buildActionButtons(),
              const SizedBox(height: 8),
            ],
          ),
        ),
        if (_isPetSelectorOpen) _buildPetSelectorModal(),
        if (_isFilterOpen) _buildFilterModal(),
        if (_matchedItem != null) _buildMatchModal(),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          GestureDetector(
            onTap: _mode == 'pet' ? () => setState(() => _isPetSelectorOpen = true) : null,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: _currentAvatar,
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => Icon(Icons.person, color: Colors.grey.shade400, size: 20),
                ),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ModeChip(
                      label: '找萌宠',
                      icon: Icons.pets,
                      isSelected: _mode == 'pet',
                      onTap: () {
                        setState(() {
                          _mode = 'pet';
                          _cards = List.from(_filteredData);
                        });
                      },
                    ),
                    _ModeChip(
                      label: '找宠友',
                      icon: Icons.person,
                      isSelected: _mode == 'people',
                      onTap: () {
                        setState(() {
                          _mode = 'people';
                          _cards = List.from(_filteredData);
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _isFilterOpen = true),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _isFilterOpen ? AppColors.primary : Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.filter_list,
                size: 20,
                color: _isFilterOpen ? Colors.white : AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 最多同时渲染的卡片数，实现懒加载：后面的卡片在滑动到时才加载
  static const int _maxVisibleCards = 3;

  Widget _buildCardStack() {
    final cardsToBuild = _cards.length > _maxVisibleCards
        ? _cards.sublist(0, _maxVisibleCards)
        : _cards;
    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          width: constraints.maxWidth,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ...cardsToBuild.asMap().entries.toList().reversed.map((e) {
                return SwipeCard(
                  key: ValueKey(e.value is MatchPetCard
                      ? (e.value as MatchPetCard).id
                      : (e.value as MatchPersonCard).id),
                  data: e.value,
                  stackIndex: e.key,
                  stackSize: cardsToBuild.length,
                  onSwipe: _handleSwipe,
                  onTap: _mode == 'pet' && e.value is MatchPetCard
                      ? () => context.push('/app/pet/${(e.value as MatchPetCard).id}')
                      : _mode == 'people' && e.value is MatchPersonCard
                          ? () => context.push('/app/profile/user/${(e.value as MatchPersonCard).id}')
                          : null,
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.refresh, size: 40, color: Colors.grey.shade400),
            ),
            const SizedBox(height: 16),
            Text(
              '没有更多匹配了',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              '尝试调整筛选条件，或者扩大范围。',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => setState(() => _isFilterOpen = true),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              child: const Text('调整筛选'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ActionBtn(icon: Icons.refresh, color: Colors.amber, size: 40, onTap: _refreshCards),
          const SizedBox(width: 16),
          _ActionBtn(icon: Icons.close, color: Colors.grey, size: 56, onTap: () => _cards.isNotEmpty ? _handleSwipe('left', 0) : null),
          const SizedBox(width: 16),
          _ActionBtn(icon: Icons.star, color: Colors.blue, size: 48, onTap: () {}),
          const SizedBox(width: 16),
          _ActionBtn(icon: Icons.favorite, color: AppColors.primary, size: 56, onTap: () => _cards.isNotEmpty ? _handleSwipe('right', 0) : null),
          const SizedBox(width: 16),
          _ActionBtn(icon: Icons.bolt, color: Colors.purple, size: 40, onTap: () {}),
        ],
      ),
    );
  }

  Widget _buildPetSelectorModal() {
    return Stack(
      children: [
        GestureDetector(
          onTap: () => setState(() => _isPetSelectorOpen = false),
          child: Container(color: Colors.black54),
        ),
        Align(
          alignment: Alignment.center,
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.large),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('选择出战萌宠', style: Theme.of(context).textTheme.titleLarge),
                      IconButton(
                        onPressed: () => setState(() => _isPetSelectorOpen = false),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      ...myPets.map((pet) {
                        final selected = _selectedPetId == pet.id;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedPetId = pet.id;
                              _isPetSelectorOpen = false;
                            });
                          },
                          child: Container(
                            width: 120,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: selected ? AppColors.primary.withOpacity(0.05) : Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(AppRadius.medium),
                              border: Border.all(
                                color: selected ? AppColors.primary : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: Column(
                              children: [
                                ClipOval(
                                  child: CachedNetworkImage(
                                    imageUrl: pet.image,
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                    errorWidget: (_, __, ___) => Icon(Icons.pets, size: 40, color: Colors.grey.shade400),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  pet.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: selected ? AppColors.primary : AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                      GestureDetector(
                        onTap: () {
                          setState(() => _isPetSelectorOpen = false);
                          context.push('/app/pet/edit/new');
                        },
                        child: Container(
                          width: 120,
                          height: 140,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(AppRadius.medium),
                            border: Border.all(
                              color: AppColors.border,
                              width: 2,
                              strokeAlign: BorderSide.strokeAlignInside,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add, size: 32, color: AppColors.textSecondary),
                              const SizedBox(height: 8),
                              Text('添加萌宠', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ).animate().scale(begin: const Offset(0.9, 0.9)).fadeIn(),
      ],
    );
  }

  Widget _buildFilterModal() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _isFilterOpen = false),
            child: Container(color: Colors.black54),
          ),
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.75,
          child: Material(
            color: Colors.white,
            child: SafeArea(
              left: false,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _mode == 'pet' ? '筛选萌宠' : '筛选宠友',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        IconButton(
                          onPressed: () => setState(() => _isFilterOpen = false),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: _mode == 'pet' ? _buildPetFilters() : _buildPeopleFilters(),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 48,
                      child: FilledButton(
                        onPressed: _applyFilters,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: const Text('应用筛选'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ).animate().slideX(begin: 1, end: 0, curve: Curves.easeOutCubic),
      ],
    );
  }

  Widget _buildPetFilters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('物种'),
        const SizedBox(height: 8),
        Row(
          children: [
            _FilterChip(label: '全部', selected: _petSpecies == 'all', onTap: () => setState(() => _petSpecies = 'all')),
            const SizedBox(width: 8),
            _FilterChip(label: '汪星人', selected: _petSpecies == 'dog', onTap: () => setState(() => _petSpecies = 'dog')),
            const SizedBox(width: 8),
            _FilterChip(label: '喵星人', selected: _petSpecies == 'cat', onTap: () => setState(() => _petSpecies = 'cat')),
          ],
        ),
        const SizedBox(height: 24),
        const Text('性别'),
        const SizedBox(height: 8),
        Row(
          children: [
            _FilterChip(label: '全部', selected: _petGender == 'all', onTap: () => setState(() => _petGender = 'all')),
            const SizedBox(width: 8),
            _FilterChip(label: '弟弟 ♂', selected: _petGender == 'male', onTap: () => setState(() => _petGender = 'male')),
            const SizedBox(width: 8),
            _FilterChip(label: '妹妹 ♀', selected: _petGender == 'female', onTap: () => setState(() => _petGender = 'female')),
          ],
        ),
        const SizedBox(height: 24),
        const Text('年龄阶段'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['幼年', '青年', '成年', '老年'].map((a) {
            final sel = _petAge.contains(a);
            return FilterChip(
              label: Text(a),
              selected: sel,
              onSelected: (_) {
                setState(() {
                  if (sel) {
                    _petAge.remove(a);
                  } else {
                    _petAge.add(a);
                  }
                });
              },
              selectedColor: AppColors.primary.withOpacity(0.2),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        Text('距离范围 ${_petDistance}km'),
        Slider(
          value: _petDistance.toDouble(),
          min: 1,
          max: 50,
          activeColor: AppColors.primary,
          onChanged: (v) => setState(() => _petDistance = v.round()),
        ),
      ],
    );
  }

  Widget _buildPeopleFilters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('身份角色'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['铲屎官', '训犬师', '新手', '资深'].map((r) {
            final sel = _peopleRoles.contains(r);
            return FilterChip(
              label: Text(r),
              selected: sel,
              onSelected: (_) {
                setState(() {
                  if (sel) {
                    _peopleRoles.remove(r);
                  } else {
                    _peopleRoles.add(r);
                  }
                });
              },
              selectedColor: AppColors.primary.withOpacity(0.2),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        const Text('性别'),
        const SizedBox(height: 8),
        Row(
          children: [
            _FilterChip(label: '全部', selected: _peopleGender == 'all', onTap: () => setState(() => _peopleGender = 'all')),
            const SizedBox(width: 8),
            _FilterChip(label: '小哥哥', selected: _peopleGender == 'male', onTap: () => setState(() => _peopleGender = 'male')),
            const SizedBox(width: 8),
            _FilterChip(label: '小姐姐', selected: _peopleGender == 'female', onTap: () => setState(() => _peopleGender = 'female')),
          ],
        ),
        const SizedBox(height: 24),
        Text('距离范围 ${_peopleDistance}km'),
        Slider(
          value: _peopleDistance.toDouble(),
          min: 1,
          max: 50,
          activeColor: AppColors.primary,
          onChanged: (v) => setState(() => _peopleDistance = v.round()),
        ),
      ],
    );
  }

  Widget _buildMatchModal() {
    final data = _matchedItem!;
    final image = data is MatchPetCard ? data.image : (data as MatchPersonCard).image;
    final name = data is MatchPetCard ? data.name : (data as MatchPersonCard).name;

    return Material(
      color: Colors.black87,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
                ).createShader(bounds),
                child: Text(
                  "It's a\nMatch!",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        height: 1.2,
                      ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '你们互相喜欢对方！',
                style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 18),
              ),
              const SizedBox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: _currentAvatar,
                      width: 96,
                      height: 96,
                      fit: BoxFit.cover,
                      errorWidget: (_, __, ___) => Icon(Icons.person, size: 48, color: Colors.white70),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.favorite, color: AppColors.primary, size: 32),
                  ),
                  ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: image,
                      width: 96,
                      height: 96,
                      fit: BoxFit.cover,
                      errorWidget: (_, __, ___) => Icon(Icons.person, size: 48, color: Colors.white70),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: () {
                    setState(() => _matchedItem = null);
                    context.push('/app/messages/1');
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  child: const Text('打招呼'),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => setState(() => _matchedItem = null),
                child: Text('继续滑动', style: TextStyle(color: Colors.white.withOpacity(0.9))),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn().scale(begin: const Offset(0.8, 0.8), curve: Curves.elasticOut);
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
          boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)] : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: isSelected ? AppColors.primary : AppColors.textSecondary),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  const _ActionBtn({
    required this.icon,
    required this.color,
    required this.size,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, size: size * 0.5, color: color),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? AppColors.primary : AppColors.border, width: 2),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: selected ? AppColors.primary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
