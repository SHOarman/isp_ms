import 'package:flutter/material.dart';
import 'package:isp_ms/core/constants/app_colors.dart';
import 'package:isp_ms/core/constants/app_strings.dart';
import 'package:isp_ms/general_widget/section_title.dart';
import 'package:isp_ms/utils/responsive.dart';

/// About Us section describing MS SJ Enterprise's mission and service.
class AboutSection extends StatelessWidget {
  final bool isBn;
  final bool isHighlighted;

  const AboutSection({
    super.key,
    required this.isBn,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        Responsive.horizontalPadding(context),
        24,
        Responsive.horizontalPadding(context),
        72,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
          child: Column(
            children: [
              SectionTitle(title: AppStrings.aboutSectionTitle(isBn)),
              const SizedBox(height: 30),
              AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOut,
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 40,
                  vertical: isMobile ? 24 : 34,
                ),
                decoration: BoxDecoration(
                  color: isHighlighted
                      ? AppColors.softPinkBg.withValues(alpha: 0.45)
                      : AppColors.surfaceWhite,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isHighlighted
                        ? AppColors.primary.withValues(alpha: 0.65)
                        : AppColors.borderLight,
                    width: isHighlighted ? 1.8 : 1.0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isHighlighted
                          ? AppColors.primary.withValues(alpha: 0.10)
                          : Colors.black.withValues(alpha: 0.04),
                      blurRadius: isHighlighted ? 18 : 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      AppStrings.aboutParagraph1(isBn),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isMobile ? 15 : 16.5,
                        color: AppColors.textDark,
                        height: 1.7,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      AppStrings.aboutParagraph2(isBn),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isMobile ? 15 : 16.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryDark,
                        height: 1.7,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
