import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../core/themes/theme.dart';
import '../../../domain/entities/doctor_entity.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard(this.doctor, {super.key});

  final DoctorEntity doctor;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 42,
                  width: 42,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage(doctor.image), fit: BoxFit.cover),
                    border: Border.all(
                      color: AppColors.lightGrey,
                      width: 1.13,
                    ),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctor.name,
                        style: AppTextStyle.buttonLarge,
                      ),
                      Text('${doctor.specialty} | ${doctor.yoe} Years'),
                      Text.rich(
                        TextSpan(
                          text: '${doctor.rating} ',
                          children: [
                            const WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Icon(
                                Icons.star_rate_rounded,
                                size: 18,
                                color: AppColors.orange,
                              ),
                            ),
                            TextSpan(text: ' ${doctor.reviewCount} Reviews'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.favorite,
                  color: AppColors.error,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      const Icon(
                        IconsaxPlusLinear.calendar,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Tomorrow',
                          style: AppTextStyle.bodyMedium.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      const Icon(
                        IconsaxPlusLinear.clock_1,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '10:30am-05:00pm',
                          style: AppTextStyle.bodyMedium.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            Row(
              children: [
                const Icon(
                  IconsaxPlusLinear.location,
                  color: AppColors.success,
                  size: 16,
                ),
                const SizedBox(width: 5),
                Text(
                  'Horizon Medical Center',
                  style: AppTextStyle.bodyMedium.copyWith(
                    color: AppColors.success,
                  ),
                ),
                const SizedBox(height: 10),
                const Spacer(),
                const Text('2km Away'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
