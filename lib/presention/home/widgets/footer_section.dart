import 'package:flutter/material.dart';
import 'package:isp_ms/core/constants/app_assets.dart';
import 'package:isp_ms/core/constants/app_colors.dart';
import 'package:isp_ms/core/constants/app_strings.dart';
import 'package:isp_ms/general_widget/section_title.dart';
import 'package:isp_ms/utils/launcher_helper.dart';
import 'package:isp_ms/utils/responsive.dart';

/// Footer contact section with PNG icons and clickable phone/email actions.
class FooterSection extends StatelessWidget {
  final bool isBn;
  final bool isHighlighted;

  const FooterSection({
    super.key,
    required this.isBn,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.softPinkBg,
        border: Border(
          top: BorderSide(
            color: isHighlighted ? AppColors.primary : AppColors.dividerPink,
            width: isHighlighted ? 2.5 : 1.0,
          ),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        Responsive.horizontalPadding(context),
        42,
        Responsive.horizontalPadding(context),
        52,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
          child: Column(
            children: [
              SectionTitle(title: AppStrings.navContact(isBn)),
              const SizedBox(height: 32),
              LayoutBuilder(
            builder: (context, constraints) {
              final int columns = constraints.maxWidth >= 900
                  ? 4
                  : constraints.maxWidth >= 560
                      ? 2
                      : 1;
              const double spacing = 24;
              final double itemWidth =
                  (constraints.maxWidth - (spacing * (columns - 1))) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  SizedBox(
                    width: itemWidth,
                    child: _FooterItem(
                      iconAsset: AppAssets.locationIcon,
                      title: AppStrings.addressTitle(isBn),
                      lines: const [
                        _FooterLine(text: AppStrings.addressValue),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: _FooterItem(
                      iconAsset: AppAssets.phoneIcon,
                      title: AppStrings.contactNumberTitle(isBn),
                      lines: [
                        _FooterLine(
                          text: '09611 289289',
                          onTap: () => LauncherHelper.callPhone('09611289289'),
                        ),
                        _FooterLine(
                          text: '01898 840641',
                          onTap: () => LauncherHelper.callPhone('01898840641'),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: _FooterItem(
                      iconAsset: AppAssets.billingIcon,
                      title: AppStrings.billingNumberTitle(isBn),
                      lines: [
                        _FooterLine(
                          text: '01898 840642',
                          onTap: () => LauncherHelper.callPhone('01898840642'),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: _FooterItem(
                      iconAsset: AppAssets.emailIcon,
                      title: AppStrings.emailTitle(isBn),
                      lines: [
                        _FooterLine(
                          text: 'contact@mssjenterprise.com',
                          onTap: () => LauncherHelper.sendEmail(
                            'contact@mssjenterprise.com',
                          ),
                        ),
                        _FooterLine(
                          text: 'mssjenterprise@gmail.com',
                          onTap: () => LauncherHelper.sendEmail(
                            'mssjenterprise@gmail.com',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterLine {
  final String text;
  final VoidCallback? onTap;

  const _FooterLine({required this.text, this.onTap});
}

class _FooterItem extends StatelessWidget {
  final String iconAsset;
  final String title;
  final List<_FooterLine> lines;

  const _FooterItem({
    required this.iconAsset,
    required this.title,
    required this.lines,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          iconAsset,
          width: 22,
          height: 22,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 6),
              ...lines.map(
                (line) => line.onTap == null
                    ? Text(
                        line.text,
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: AppColors.textMuted,
                          height: 1.5,
                        ),
                      )
                    : MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: line.onTap,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 1.5),
                            child: Text(
                              line.text,
                              style: const TextStyle(
                                fontSize: 13.5,
                                color: AppColors.textMuted,
                                height: 1.5,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.dividerPink,
                              ),
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
