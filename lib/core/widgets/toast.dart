import 'package:flutter/material.dart';

/// Toast 类型：success / error / info
enum ToastType { success, error, info }

/// 全局 NavigatorKey，用于 showToast 获取 Overlay
final GlobalKey<NavigatorState> toastNavigatorKey = GlobalKey<NavigatorState>();

/// 全局 Toast - 按设计 6.7
/// fixed top-4，居中，rounded-full，shadow-lg，slide-in
/// success=绿，error=红，info=蓝，3000ms 自动关闭
void showToast(String message, [ToastType type = ToastType.info]) {
  final overlay = toastNavigatorKey.currentState?.overlay;
  if (overlay == null) return;
  final entry = OverlayEntry(builder: (_) => _ToastOverlay(message: message, type: type));
  overlay.insert(entry);
  Future.delayed(const Duration(milliseconds: 3000), () {
    try {
      entry.remove();
    } catch (_) {}
  });
}

/// 有 context 时可用此版本（不依赖全局 key）
void showToastWithContext(BuildContext context, String message, [ToastType type = ToastType.info]) {
  final overlay = Overlay.of(context, rootOverlay: true);
  final entry = OverlayEntry(builder: (_) => _ToastOverlay(message: message, type: type));
  overlay.insert(entry);
  Future.delayed(const Duration(milliseconds: 3000), () {
    try {
      entry.remove();
    } catch (_) {}
  });
}

class _ToastOverlay extends StatefulWidget {
  const _ToastOverlay({required this.message, required this.type});

  final String message;
  final ToastType type;

  @override
  State<_ToastOverlay> createState() => _ToastOverlayState();
}

class _ToastOverlayState extends State<_ToastOverlay> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 200), vsync: this);
    _slideAnimation = Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (color, icon, bgColor) = _styleForType(widget.type);
    return Positioned(
      top: MediaQuery.of(context).padding.top + 16,
      left: 24,
      right: 24,
      child: SlideTransition(
        position: _slideAnimation,
        child: Material(
          color: Colors.transparent,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(999),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 16, offset: const Offset(0, 4)),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 20, color: color),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      widget.message,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: color),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  (Color, IconData, Color) _styleForType(ToastType type) {
    switch (type) {
      case ToastType.success:
        return (const Color(0xFF48C9B0), Icons.check_circle, const Color(0xFFE8F8F5));
      case ToastType.error:
        return (const Color(0xFFEF4444), Icons.cancel, const Color(0xFFFEF2F2));
      case ToastType.info:
        return (const Color(0xFF3B82F6), Icons.info, const Color(0xFFEFF6FF));
    }
  }
}
