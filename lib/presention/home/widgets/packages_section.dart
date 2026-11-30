import 'package:flutter/material.dart';
import 'package:isp_ms/core/constants/app_strings.dart';
import 'package:isp_ms/core/data/packages_data.dart';
import 'package:isp_ms/general_widget/section_title.dart';
import 'package:isp_ms/presention/home/widgets/package_card.dart';
import 'package:isp_ms/utils/responsive.dart';

/// Responsive pricing grid displaying all 8 internet packages.
class PackagesSection extends StatelessWidget {
  final bool isBn;

  const PackagesSection({super.key, required this.isBn});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: 48,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
          child: Column(
            children: [
              SectionTitle(title: AppStrings.packagesSectionTitle(isBn)),
              const SizedBox(height: 36),
              LayoutBuilder(
                builder: (context, constraints) {
                  const double spacing = 22;
                  final int columns = constraints.maxWidth >= 1024
                      ? 4
                      : constraints.maxWidth >= 600
                          ? 2
                          : 1;
                  final double cardWidth =
                      (constraints.maxWidth - (spacing * (columns - 1))) /
                          columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: PackagesData.packages
                        .map(
                          (pkg) => SizedBox(
                            width: cardWidth,
                            child: PackageCard(package: pkg, isBn: isBn),
                          ),
                        )
                        .toList(),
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
