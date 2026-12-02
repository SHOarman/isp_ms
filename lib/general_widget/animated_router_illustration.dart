import 'package:flutter/material.dart';

/// Vector router illustration matching `assets/icon/router.svg` with animated
/// green status LEDs that blink on and off like a real router.
class AnimatedRouterIllustration extends StatefulWidget {
  final double height;

  const AnimatedRouterIllustration({
    super.key,
    this.height = 230,
  });

  @override
  State<AnimatedRouterIllustration> createState() =>
      _AnimatedRouterIllustrationState();
}

class _AnimatedRouterIllustrationState extends State<AnimatedRouterIllustration>
    with TickerProviderStateMixin {
  late final AnimationController _ledController;
  late final AnimationController _wifiController;
  late final AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _ledController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
    _wifiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1050),
    )..repeat();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ledController.dispose();
    _wifiController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Original router.svg viewBox is 480 x 320 (aspect ratio 1.5).
    final width = widget.height * 1.5;

    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _ledController,
          _wifiController,
          _floatController,
        ]),
        builder: (context, _) {
          final floatT = Curves.easeInOut.transform(_floatController.value);
          return CustomPaint(
            size: Size(width, widget.height),
            painter: _RouterPainter(
              ledProgress: _ledController.value,
              wifiProgress: _wifiController.value,
              floatProgress: floatT,
            ),
          );
        },
      ),
    );
  }
}

class _RouterPainter extends CustomPainter {
  final double ledProgress;
  final double wifiProgress;
  final double floatProgress;

  _RouterPainter({
    required this.ledProgress,
    required this.wifiProgress,
    required this.floatProgress,
  });

  static const Color _accentRose = Color(0xFFC96E73);
  static const Color _bodyStroke = Color(0xFFD9A0A3);
  static const Color _groundLine = Color(0xFFE6D9D9);
  static const Color _ledOnColor = Color(0xFF63B874);
  static const Color _ledGlowColor = Color(0xFF81B88B);
  static const Color _ledOffColor = Color(0xFFD5E2D7);

  /// Returns a smooth [0.0, 1.0] intensity for an LED given active [windows]
  /// in normalized cycle time `[0, 1)`.
  double _ledIntensity(List<(double, double)> windows) {
    for (final (start, end) in windows) {
      if (ledProgress >= start && ledProgress <= end) {
        const fade = 0.03;
        if (ledProgress < start + fade) {
          return ((ledProgress - start) / fade).clamp(0.0, 1.0);
        }
        if (ledProgress > end - fade) {
          return ((end - ledProgress) / fade).clamp(0.0, 1.0);
        }
        return 1.0;
      }
    }
    return 0.0;
  }

  /// Matches [WifiConnectingLoader] 4-step signal bar opacity curve (`1 -> 2 -> 3 -> 4`).
  double _wifiBarOpacity(double start) {
    final t = wifiProgress;
    if (t < start) return 0.16;
    if (t < start + 0.16) {
      return 0.16 + ((t - start) / 0.16) * 0.84;
    }
    if (t < 0.85) return 1.0;
    return 1.0 - ((t - 0.85) / 0.15) * 0.84;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final scaleX = size.width / 480.0;
    final scaleY = size.height / 320.0;

    canvas.save();
    canvas.scale(scaleX, scaleY);

    // Ground shadow line stays grounded while router floats up and down
    final shadowInset = 18.0 * (1.0 - floatProgress);
    final groundPaint = Paint()
      ..color = _groundLine.withValues(alpha: 0.6 + 0.4 * floatProgress)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(78 + shadowInset, 291),
      Offset(402 - shadowInset, 291),
      groundPaint,
    );

    // Smooth vertical floating motion (-12 to +4 in viewBox units)
    final floatDy = -12.0 + (16.0 * floatProgress);
    canvas.translate(0, floatDy);

    // Antennas
    final antennaPaint = Paint()
      ..color = _accentRose
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(125, 142), const Offset(105, 42), antennaPaint);
    canvas.drawLine(const Offset(355, 142), const Offset(375, 42), antennaPaint);

    // Wi-Fi signal arcs above router (same 4-step connecting animation as loader)
    final barOpacities = [
      _wifiBarOpacity(0.0), // dot
      _wifiBarOpacity(0.18), // inner arc
      _wifiBarOpacity(0.38), // middle arc
      _wifiBarOpacity(0.58), // outer arc
    ];

    Paint wifiArcPaint(double opacity) => Paint()
      ..color = _accentRose.withValues(alpha: opacity.clamp(0.16, 1.0))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round;

    final outerArc = Path()
      ..moveTo(171, 106)
      ..arcToPoint(
        const Offset(309, 106),
        radius: const Radius.circular(98),
        clockwise: true,
      );
    final midArc = Path()
      ..moveTo(196, 130)
      ..arcToPoint(
        const Offset(284, 130),
        radius: const Radius.circular(63),
        clockwise: true,
      );
    final innerArc = Path()
      ..moveTo(220, 153)
      ..arcToPoint(
        const Offset(260, 153),
        radius: const Radius.circular(29),
        clockwise: true,
      );

    canvas.drawPath(outerArc, wifiArcPaint(barOpacities[3]));
    canvas.drawPath(midArc, wifiArcPaint(barOpacities[2]));
    canvas.drawPath(innerArc, wifiArcPaint(barOpacities[1]));

    // Wi-Fi center dot
    canvas.drawCircle(
      const Offset(240, 173),
      6,
      Paint()
        ..color = _accentRose.withValues(alpha: barOpacities[0].clamp(0.16, 1.0)),
    );

    // Router body
    final bodyRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(64, 164, 352, 96),
      const Radius.circular(28),
    );
    canvas.drawRRect(bodyRect, Paint()..color = Colors.white);
    canvas.drawRRect(
      bodyRect,
      Paint()
        ..color = _bodyStroke
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7,
    );

    // Router feet
    final feetPaint = Paint()
      ..color = _bodyStroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(106, 262), const Offset(106, 279), feetPaint);
    canvas.drawLine(const Offset(374, 262), const Offset(374, 279), feetPaint);

    // Three green status LEDs with staggered on/off blinking
    final ledIntensities = [
      // LED 1 (Power): steady on with brief off-blink
      _ledIntensity([(0.0, 0.72), (0.84, 1.0)]),
      // LED 2 (Internet): active data blinking
      _ledIntensity([(0.05, 0.25), (0.35, 0.55), (0.65, 0.85)]),
      // LED 3 (Wi-Fi): alternating activity blinking
      _ledIntensity([(0.15, 0.38), (0.48, 0.72), (0.82, 0.96)]),
    ];
    const ledCenters = [
      Offset(330, 211),
      Offset(360, 211),
      Offset(390, 211),
    ];

    for (int i = 0; i < ledCenters.length; i++) {
      final intensity = ledIntensities[i];
      if (intensity > 0.05) {
        canvas.drawCircle(
          ledCenters[i],
          13,
          Paint()..color = _ledGlowColor.withValues(alpha: 0.32 * intensity),
        );
      }
      final color = Color.lerp(_ledOffColor, _ledOnColor, intensity)!;
      canvas.drawCircle(ledCenters[i], 8, Paint()..color = color);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _RouterPainter oldDelegate) =>
      oldDelegate.ledProgress != ledProgress ||
      oldDelegate.wifiProgress != wifiProgress ||
      oldDelegate.floatProgress != floatProgress;
}
