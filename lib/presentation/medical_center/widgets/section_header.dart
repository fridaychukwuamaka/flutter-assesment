import 'package:flutter/material.dart';
import '../../../core/themes/theme.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    required this.label,
    super.key,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 10,
      children: [
        Text(
          label,
          style: AppTextStyle.bodyLarge.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            textStyle: const TextStyle(fontWeight: FontWeight.w500),
          ),
          child: const Row(
            children: [
              Text('See All'),
              Icon(Icons.keyboard_arrow_right),
            ],
          ),
        ),
      ],
    );
  }
}
