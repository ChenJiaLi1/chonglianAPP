import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../match_data.dart';

/// 可滑动匹配卡片
class SwipeCard extends StatefulWidget {
  const SwipeCard({
    super.key,
    required this.data,
    required this.onSwipe,
    this.onTap,
    this.stackIndex = 0,
    this.stackSize = 1,
  });

  final Object data;
  final void Function(String direction, double startOffsetX) onSwipe;
  final VoidCallback? onTap;
  final int stackIndex;
  final int stackSize;

  @override
  State<SwipeCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<SwipeCard> {
  double _dragOffset = 0;

  void _onDragUpdate(DragUpdateDetails d) {
    setState(() => _dragOffset += d.delta.dx);
  }

  void _onDragEnd(DragEndDetails d) {
    const threshold = 80.0;
    final velocity = d.velocity.pixelsPerSecond.dx;

    if (_dragOffset > threshold || velocity > 300) {
      _triggerSwipe(1);
    } else if (_dragOffset < -threshold || velocity < -300) {
      _triggerSwipe(-1);
    } else {
      setState(() => _dragOffset = 0);
    }
  }

  void _triggerSwipe(int direction) {
    final startX = _dragOffset;
    widget.onSwipe(direction > 0 ? 'right' : 'left', startX);
  }

  @override
  Widget build(BuildContext context) {
    final scale = widget.stackIndex == 0 ? 1.0 : 0.95 - (widget.stackIndex * 0.02);
    final topOffset = widget.stackIndex * 10.0;
    final rotate = (_dragOffset / 300).clamp(-0.3, 0.3);
    final likeOpacity = _dragOffset > 20
        ? ((_dragOffset - 20) / 130).clamp(0.0, 1.0)
        : 0.0;
    final nopeOpacity = _dragOffset < -20
        ? ((-_dragOffset - 20) / 130).clamp(0.0, 1.0)
        : 0.0;

    return Positioned.fill(
      child: RepaintBoundary(
        child: Transform.translate(
          offset: Offset(_dragOffset, 0),
          child: AnimatedScale(
            scale: scale,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            child: AnimatedPadding(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              padding: EdgeInsets.only(top: topOffset),
              child: Transform.rotate(
                angle: rotate,
                child: GestureDetector(
                  onHorizontalDragUpdate: _onDragUpdate,
                  onHorizontalDragEnd: _onDragEnd,
                  onTap: widget.onTap,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppRadius.large),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        _buildContent(),
                        if (likeOpacity > 0) _buildLikeOverlay(likeOpacity),
                        if (nopeOpacity > 0) _buildNopeOverlay(nopeOpacity),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    final isPet = widget.data is MatchPetCard;
    final name = isPet
        ? (widget.data as MatchPetCard).name
        : (widget.data as MatchPersonCard).name;
    final age = isPet
        ? (widget.data as MatchPetCard).age
        : (widget.data as MatchPersonCard).age;
    final gender = isPet
        ? (widget.data as MatchPetCard).gender
        : (widget.data as MatchPersonCard).gender;
    final image = isPet
        ? (widget.data as MatchPetCard).image
        : (widget.data as MatchPersonCard).image;
    final distance = isPet
        ? (widget.data as MatchPetCard).distance
        : (widget.data as MatchPersonCard).distance;
    final tags = isPet
        ? (widget.data as MatchPetCard).tags
        : (widget.data as MatchPersonCard).tags;
    final verified = isPet
        ? (widget.data as MatchPetCard).verified
        : (widget.data as MatchPersonCard).verified;

    final subtitle = isPet
        ? (widget.data as MatchPetCard).breed
        : (widget.data as MatchPersonCard).role;

    return Stack(
      fit: StackFit.expand,
      children: [
        CachedNetworkImage(
          imageUrl: image,
          fit: BoxFit.cover,
          memCacheWidth: 800,
          memCacheHeight: 1200,
          fadeInDuration: Duration.zero,
          placeholder: (_, __) => Container(
            color: Colors.grey.shade200,
            child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
          errorWidget: (_, __, ___) => Container(
            color: Colors.grey.shade300,
            child: Icon(Icons.image_not_supported, size: 64, color: Colors.grey.shade500),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withOpacity(0.4),
                Colors.black.withOpacity(0.85),
              ],
              stops: const [0.3, 0.6, 1.0],
            ),
          ),
        ),
        Positioned(
          left: 24,
          right: 24,
          bottom: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    age,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    gender == 'female' ? '♀' : '♂',
                    style: TextStyle(
                      color: gender == 'female'
                          ? Colors.pink.shade300
                          : Colors.blue.shade300,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.location_on, size: 14, color: Colors.white.withOpacity(0.9)),
                  const SizedBox(width: 4),
                  Text(
                    distance,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: tags
                    .map((t) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            t,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
        if (verified)
          Positioned(
            top: 16,
            right: 16,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.verified, size: 14, color: AppColors.success),
                      const SizedBox(width: 4),
                      const Text(
                        '已认证',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLikeOverlay(double opacity) {
    return Positioned(
      top: 32,
      left: 32,
      child: Opacity(
        opacity: opacity,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.green.shade400, width: 4),
            borderRadius: BorderRadius.circular(8),
          ),
          transform: Matrix4.rotationZ(-0.2),
          child: const Text(
            '喜欢',
            style: TextStyle(
              color: Colors.green,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 4,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNopeOverlay(double opacity) {
    return Positioned(
      top: 32,
      right: 32,
      child: Opacity(
        opacity: opacity,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.red.shade500, width: 4),
            borderRadius: BorderRadius.circular(8),
          ),
          transform: Matrix4.rotationZ(0.2),
          child: const Text(
            '不喜欢',
            style: TextStyle(
              color: Colors.red,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 4,
            ),
          ),
        ),
      ),
    );
  }
}
