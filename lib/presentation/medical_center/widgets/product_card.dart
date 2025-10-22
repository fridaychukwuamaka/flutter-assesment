import 'package:flutter/material.dart';
import '../../../core/themes/theme.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    required this.iconColor,
    required this.bgColor,
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
  });

  final Color iconColor;
  final Color bgColor;
  final Widget icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 6.3,
              vertical: 7.6,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: iconColor.withValues(alpha: 0.2),
              border: Border.all(color: iconColor),
            ),
            child: icon,
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyle.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: AppTextStyle.bodySmall.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
