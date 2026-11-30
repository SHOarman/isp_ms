import 'package:flutter/material.dart';
import 'package:isp_ms/core/constants/app_assets.dart';
import 'package:isp_ms/core/constants/app_colors.dart';
import 'package:isp_ms/core/constants/app_strings.dart';
import 'package:isp_ms/general_widget/primary_button.dart';
import 'package:isp_ms/utils/responsive.dart';

/// Hero banner featuring headline, subtitle, CTA button, and router artwork.
class HeroSection extends StatelessWidget {
  final bool isBn;
  final VoidCallback onViewPackagesTap;

  const HeroSection({
    super.key,
    required this.isBn,
    required this.onViewPackagesTap,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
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
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _HeroWavePainter()),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.horizontalPadding(context),
              vertical: isMobile ? 36 : 56,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: Responsive.maxContentWidth),
                child: isMobile
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _HeroText(
                            isBn: isBn,
                            isMobile: true,
                            onViewPackagesTap: onViewPackagesTap,
                          ),
                          const SizedBox(height: 28),
                          Center(
                            child: Image.asset(
                              AppAssets.routerIcon,
                              height: 190,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            flex: 6,
                            child: _HeroText(
                              isBn: isBn,
                              isMobile: false,
                              onViewPackagesTap: onViewPackagesTap,
                            ),
                          ),
                          const SizedBox(width: 32),
                          Expanded(
                            flex: 4,
                            child: Center(
                              child: Image.asset(
                                AppAssets.routerIcon,
                                height: 230,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  final bool isBn;
  final bool isMobile;
  final VoidCallback onViewPackagesTap;

  const _HeroText({
    required this.isBn,
    required this.isMobile,
    required this.onViewPackagesTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.heroTitle(isBn),
          style: TextStyle(
            fontSize: isMobile ? 30 : 42,
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          AppStrings.heroSubtitle(isBn),
          style: TextStyle(
            fontSize: isMobile ? 16 : 18,
            color: AppColors.textMuted,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 26),
        PrimaryButton(
          label: AppStrings.viewPackagesBtn(isBn),
          icon: Icons.wifi,
          onPressed: onViewPackagesTap,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ],
    );
  }
}

class _HeroWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, size.height * 0.72)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.55,
        size.width * 0.55,
        size.height * 0.78,
      )
      ..quadraticBezierTo(
        size.width * 0.80,
        size.height * 0.96,
        size.width,
        size.height * 0.70,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
