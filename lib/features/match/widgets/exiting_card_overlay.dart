import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../match_data.dart';

/// 飞出中的卡片覆盖层：在主列表移除卡片后，由覆盖层负责动画，避免闪屏
class ExitingCardOverlay extends StatefulWidget {
  const ExitingCardOverlay({
    super.key,
    required this.data,
    required this.direction,
    required this.startOffsetX,
    required this.onComplete,
  });

  final Object data;
  final int direction;
  final double startOffsetX;
  final VoidCallback onComplete;

  @override
  State<ExitingCardOverlay> createState() => _ExitingCardOverlayState();
}

class _ExitingCardOverlayState extends State<ExitingCardOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );
    _animation = Tween<Offset>(
      begin: Offset(widget.startOffsetX, 0),
      end: Offset(widget.direction * 600, 0),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));
    _controller.forward().then((_) {
      if (mounted) widget.onComplete();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Transform.translate(
              offset: _animation.value,
              child: _CardContent(data: widget.data),
            );
          },
        ),
      ),
    );
  }
}

class _CardContent extends StatelessWidget {
  const _CardContent({required this.data});

  final Object data;

  @override
  Widget build(BuildContext context) {
    final isPet = data is MatchPetCard;
    final name = isPet
        ? (data as MatchPetCard).name
        : (data as MatchPersonCard).name;
    final age = isPet ? (data as MatchPetCard).age : (data as MatchPersonCard).age;
    final gender = isPet
        ? (data as MatchPetCard).gender
        : (data as MatchPersonCard).gender;
    final image = isPet
        ? (data as MatchPetCard).image
        : (data as MatchPersonCard).image;
    final distance = isPet
        ? (data as MatchPetCard).distance
        : (data as MatchPersonCard).distance;
    final tags = isPet
        ? (data as MatchPetCard).tags
        : (data as MatchPersonCard).tags;
    final verified = isPet
        ? (data as MatchPetCard).verified
        : (data as MatchPersonCard).verified;
    final subtitle = isPet
        ? (data as MatchPetCard).breed
        : (data as MatchPersonCard).role;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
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
            CachedNetworkImage(
              imageUrl: image,
              fit: BoxFit.cover,
              fadeInDuration: Duration.zero,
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
                      Text(name, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      Text(age, style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 20)),
                      const SizedBox(width: 4),
                      Text(gender == 'female' ? '♀' : '♂', style: TextStyle(color: gender == 'female' ? Colors.pink.shade300 : Colors.blue.shade300, fontSize: 20)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14)),
                      const SizedBox(width: 8),
                      Icon(Icons.location_on, size: 14, color: Colors.white.withOpacity(0.9)),
                      const SizedBox(width: 4),
                      Text(distance, style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: tags.map((t) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
                    )).toList(),
                  ),
                ],
              ),
            ),
            if (verified)
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.verified, size: 14, color: AppColors.success),
                      const SizedBox(width: 4),
                      const Text('已认证', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
