import 'package:flutter/material.dart';
import 'package:isp_ms/core/constants/app_colors.dart';

/// Centered section heading flanked by thin decorative horizontal lines.
class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 160),
            height: 1.2,
            color: AppColors.dividerPink,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
        ),
        Flexible(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 160),
            height: 1.2,
            color: AppColors.dividerPink,
          ),
        ),
      ],
    );
  }
}
