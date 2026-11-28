import 'package:flutter/material.dart';
import 'package:mangabuddy/core/theme/app_colors.dart';

class RatingBadge extends StatelessWidget {
  final num rating;

  const RatingBadge({super.key, required this.rating});

  Color get _color {
    if (rating >= 7) return AppColors.success;
    if (rating >= 5) return AppColors.warning;
    return AppColors.error;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: _color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        rating.toStringAsFixed(1),
        style: const TextStyle(
          color: AppColors.background,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
