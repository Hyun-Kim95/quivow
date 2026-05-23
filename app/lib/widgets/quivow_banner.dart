import 'package:flutter/material.dart';
import 'package:quivow_app/core/theme/app_theme.dart';

enum QuivowBannerVariant { info, warn }

class QuivowBanner extends StatelessWidget {
  const QuivowBanner({
    required this.message,
    super.key,
    this.variant = QuivowBannerVariant.info,
  });

  final String message;
  final QuivowBannerVariant variant;

  @override
  Widget build(BuildContext context) {
    final bg = variant == QuivowBannerVariant.warn
        ? QuivowColors.failure.withValues(alpha: 0.15)
        : QuivowColors.primary.withValues(alpha: 0.12);
    final fg = variant == QuivowBannerVariant.warn
        ? QuivowColors.failure
        : QuivowColors.primary;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        message,
        style: TextStyle(color: fg, fontWeight: FontWeight.w500),
      ),
    );
  }
}
