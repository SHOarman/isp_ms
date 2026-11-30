import 'package:flutter/material.dart';
import 'package:isp_ms/core/constants/app_assets.dart';
import 'package:isp_ms/core/constants/app_colors.dart';
import 'package:isp_ms/core/constants/app_strings.dart';
import 'package:isp_ms/general_widget/primary_button.dart';
import 'package:isp_ms/utils/responsive.dart';

/// Top navigation bar with brand logo, links, language switcher, and CTA.
class NavbarSection extends StatelessWidget {
  final bool isBn;
  final int activeIndex;
  final ValueChanged<int> onNavTap;
  final VoidCallback onToggleLanguage;
  final VoidCallback onContactTap;
  final VoidCallback onMenuTap;

  const NavbarSection({
    super.key,
    required this.isBn,
    required this.activeIndex,
    required this.onNavTap,
    required this.onToggleLanguage,
    required this.onContactTap,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Container(
      width: double.infinity,
      color: AppColors.surfaceWhite,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: 14,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: _BrandLogo()),
              if (isDesktop) ...[
                Row(
                  children: [
                    _NavLink(
                      label: AppStrings.navHome(isBn),
                      isActive: activeIndex == 0,
                      onTap: () => onNavTap(0),
                    ),
                    _NavLink(
                      label: AppStrings.navPackages(isBn),
                      isActive: activeIndex == 1,
                      onTap: () => onNavTap(1),
                    ),
                    _NavLink(
                      label: AppStrings.navAbout(isBn),
                      isActive: activeIndex == 2,
                      onTap: () => onNavTap(2),
                    ),
                    _NavLink(
                      label: AppStrings.navContact(isBn),
                      isActive: activeIndex == 3,
                      onTap: () => onNavTap(3),
                    ),
                    const SizedBox(width: 12),
                    _LanguageToggle(isBn: isBn, onToggle: onToggleLanguage),
                    const SizedBox(width: 18),
                    PrimaryButton(
                      label: AppStrings.contactUsBtn(isBn),
                      icon: Icons.phone,
                      onPressed: onContactTap,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 11,
                      ),
                    ),
                  ],
                ),
              ] else ...[
                Row(
                  children: [
                    _LanguageToggle(isBn: isBn, onToggle: onToggleLanguage),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: onMenuTap,
                      icon: const Icon(Icons.menu, color: AppColors.textDark),
                      tooltip: 'Menu',
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _BrandLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          AppAssets.wifiIcon,
          width: 42,
          height: 42,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                AppStrings.brandName,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                  letterSpacing: 0.4,
                ),
              ),
              Text(
                AppStrings.brandTagline,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.5,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: isActive ? AppColors.primary : AppColors.textDark,
              ),
            ),
            const SizedBox(height: 3),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 2,
              width: isActive ? 26 : 0,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageToggle extends StatelessWidget {
  final bool isBn;
  final VoidCallback onToggle;

  const _LanguageToggle({required this.isBn, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 14, color: AppColors.textDark),
            children: [
              TextSpan(
                text: 'EN',
                style: TextStyle(
                  fontWeight: !isBn ? FontWeight.w700 : FontWeight.w400,
                  color: !isBn ? AppColors.primary : AppColors.textMuted,
                ),
              ),
              const TextSpan(text: ' | '),
              TextSpan(
                text: 'বাংলা',
                style: TextStyle(
                  fontWeight: isBn ? FontWeight.w700 : FontWeight.w400,
                  color: isBn ? AppColors.primary : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
