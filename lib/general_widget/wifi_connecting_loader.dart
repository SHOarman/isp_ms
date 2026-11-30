import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:isp_ms/core/constants/app_colors.dart';

/// Smooth real-time 4-bar Wi-Fi connecting loader (Stateless, no text).
class WifiConnectingLoader extends StatelessWidget {
  WifiConnectingLoader({super.key});

  final ValueNotifier<int> _cycle = ValueNotifier<int>(0);

  double _barOpacity(double t, double start) {
    if (t < start) return 0.16;
    if (t < start + 0.16) {
      return 0.16 + ((t - start) / 0.16) * 0.84;
    }
    if (t < 0.85) return 1.0;
    return 1.0 - ((t - 0.85) / 0.15) * 0.84;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.heroGradientStart,
            AppColors.heroGradientEnd,
          ],
        ),
      ),
      child: Center(
        child: ValueListenableBuilder<int>(
          valueListenable: _cycle,
          builder: (context, cycle, _) {
            return TweenAnimationBuilder<double>(
              key: ValueKey(cycle),
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1050),
              onEnd: () => _cycle.value = cycle + 1,
              builder: (context, t, _) {
                return CustomPaint(
                  size: const Size(92, 74),
                  painter: _WifiBarsPainter(
                    opacities: [
                      _barOpacity(t, 0.0),
                      _barOpacity(t, 0.18),
                      _barOpacity(t, 0.38),
                      _barOpacity(t, 0.58),
                    ],
                    color: const Color(0xFFC46D6E),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _WifiBarsPainter extends CustomPainter {
  final List<double> opacities;
  final Color color;

  _WifiBarsPainter({required this.opacities, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height - 8);

    // Bar 1: bottom dot
    final dotPaint = Paint()
      ..color = color.withValues(alpha: opacities[0].clamp(0.16, 1.0))
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 5.5, dotPaint);

    // Bars 2, 3, 4: concentric arcs
    const radii = [17.0, 29.0, 41.0];
    for (int i = 0; i < radii.length; i++) {
      final arcPaint = Paint()
        ..color = color.withValues(alpha: opacities[i + 1].clamp(0.16, 1.0))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6.5
        ..strokeCap = StrokeCap.round;

      final rect = Rect.fromCircle(center: center, radius: radii[i]);
      canvas.drawArc(rect, -math.pi * 0.78, math.pi * 0.56, false, arcPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _WifiBarsPainter oldDelegate) => true;
}
