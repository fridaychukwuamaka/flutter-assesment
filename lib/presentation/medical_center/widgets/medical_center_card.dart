import 'package:flutter/material.dart';
import '../../../core/themes/theme.dart';
import '../../../gen/assets.gen.dart';

class MedicalCenterCard extends StatelessWidget {
  const MedicalCenterCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 0.88,
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(10),
                child: Assets.images.hospital.image(fit: BoxFit.fitWidth, width: double.infinity),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Tyna Medical Center',
              style: AppTextStyle.bodyLarge.copyWith(
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              'Udomsuk, Bang Na',
              style: AppTextStyle.bodyMedium,
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '+2K Review',
                  style: AppTextStyle.bodySmall,
                ),

                Text.rich(
                  const TextSpan(
                    text: '4.8 ',
                    children: [
                      WidgetSpan(
                        child: Icon(
                          Icons.star_rate_rounded,
                          color: AppColors.orange,
                        ),
                      ),
                    ],
                  ),
                  style: AppTextStyle.bodyMedium.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
