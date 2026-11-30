import 'package:flutter/material.dart';

/// Subtle elevation/scale wrapper for interactive cards on web hover (Stateless).
class HoverCard extends StatelessWidget {
  final Widget child;
  final BorderRadius borderRadius;
  final ValueNotifier<bool> _hovered = ValueNotifier<bool>(false);

  HoverCard({
    super.key,
    required this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(14)),
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _hovered.value = true,
      onExit: (_) => _hovered.value = false,
      child: ValueListenableBuilder<bool>(
        valueListenable: _hovered,
        builder: (context, hovered, childWidget) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            transform: Matrix4.translationValues(0, hovered ? -4 : 0, 0),
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: hovered ? 0.10 : 0.05),
                  blurRadius: hovered ? 18 : 10,
                  offset: Offset(0, hovered ? 8 : 4),
                ),
              ],
            ),
            child: childWidget,
          );
        },
        child: child,
      ),
    );
  }
}
