import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../core/themes/theme.dart';
import '../../domain/entities/doctor_entity.dart';
import '../../gen/assets.gen.dart';
import 'widgets/doctor_card.dart';
import 'widgets/medical_center_card.dart';
import 'widgets/product_card.dart';
import 'widgets/section_header.dart';

class MedicalCenterPage extends StatelessWidget {
  const MedicalCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: const Text('Medical Center'),
        toolbarHeight: 87,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: Colors.grey,
                    ),
                    width: 60,
                    height: 3,
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppStyle.appPaddingVal),
                    child: Column(
                      children: [
                        Row(
                          spacing: 10,
                          children: [
                            Expanded(
                              child: TextField(
                                cursorHeight: 12,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 15,
                                  ),
                                  prefixIcon: const IconButton(
                                    icon: Icon(
                                      IconsaxPlusLinear.search_normal_1,
                                      color: AppColors.black,
                                      size: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    onPressed: null,
                                  ),
                                  suffixIcon: IconButton(
                                    icon: Assets.icons.filter.svg(height: 18),
                                    onPressed: null,
                                  ),
                                  hintText: 'Search',
                                  filled: true,
                                  fillColor: AppColors.lightGrey,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: const BorderSide(
                                      color: AppColors.lightGrey,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: const BorderSide(
                                      color: AppColors.lightGrey,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: const BorderSide(
                                      color: AppColors.lightGrey,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: AppColors.lightGrey,
                              ),
                              padding: const EdgeInsets.all(15),
                              child: const Icon(
                                IconsaxPlusLinear.map,
                                color: AppColors.primary,
                                weight: 2,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 25),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.lightBlue,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  spacing: 10,
                                  children: [
                                    Container(
                                      height: 36,
                                      width: 36,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(Assets.images.doc1.path),
                                          fit: BoxFit.cover,
                                        ),
                                        border: Border.all(
                                          color: AppColors.lightGrey,
                                          width: 1.13,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                    ),

                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Jason Smith',
                                          style: AppTextStyle.bodyLarge.copyWith(
                                            color: AppColors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          'Dentist ABC Medical Center',
                                          style: AppTextStyle.bodyMedium.copyWith(),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                spacing: 10,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          spacing: 12,
                                          children: [
                                            const Icon(
                                              IconsaxPlusLinear.calendar_tick,
                                              color: AppColors.white,
                                              size: 18,
                                            ),
                                            Text(
                                              '7 October 2021',
                                              style: AppTextStyle.bodyMedium.copyWith(
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 5),
                                        Row(
                                          spacing: 12,
                                          children: [
                                            const Icon(
                                              IconsaxPlusLinear.clock_1,
                                              color: AppColors.white,
                                              size: 18,
                                              // fontWeight: FontWeight.w700,
                                            ),
                                            Text(
                                              '08:00 AM -10:00 AM',
                                              style: AppTextStyle.bodyMedium.copyWith(
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const CircleAvatar(
                                    backgroundColor: AppColors.white,
                                    child: Icon(
                                      IconsaxPlusBold.send_2,
                                      color: AppColors.success,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 10,
                          children: List.generate(
                            3,
                            (index) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 2),
                              height: 3,
                              width: 15,
                              decoration: BoxDecoration(
                                color: index == 0 ? AppColors.primary : AppColors.primary.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 25),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          padding: EdgeInsets.zero,
                          children: [
                            ProductCard(
                              iconColor: const Color(0xFFA0B6EA),
                              bgColor: const Color(0xFFF9F5FF),
                              icon: Assets.icons.menuBoard.svg(),
                              title: 'Book Doctor\nAppointment',
                              subtitle: 'Find a Doctor or Specialist',
                            ),
                            ProductCard(
                              iconColor: const Color(0xFFAAF0C4),
                              bgColor: const Color(0xFFEDFCF2),
                              icon: Assets.icons.building.svg(),
                              title: 'Book Hospital\nAppointment',
                              subtitle: 'Locate nearby hospital to visit',
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const SectionHeader(label: 'Categories'),
                        const SizedBox(height: 10),
                        GridView.builder(
                          padding: EdgeInsets.zero,
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: Categories.values.length,

                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                          ),
                          itemBuilder: (context, index) {
                            final category = Categories.values[index];
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: AppColors.lightGrey,
                              ),
                              padding: const EdgeInsets.all(10),
                              alignment: Alignment.center,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: category.icon),
                                  const SizedBox(height: 5),
                                  Text(
                                    category.name,
                                    style: AppTextStyle.bodySmall.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        const SectionHeader(label: 'Nearest Doctors'),
                        const SizedBox(height: 10),
                        ...List.generate(nearestDoctors.length, (index) => DoctorCard(nearestDoctors[index])),
                        const SizedBox(height: 10),
                        const SectionHeader(label: 'Nearest Medical Center'),
                      ],
                    ),
                  ),
                  AspectRatio(
                    aspectRatio: 1.7,
                    child: ListView.separated(
                      itemCount: 3,
                      padding: const EdgeInsets.symmetric(horizontal: 20).copyWith(bottom: 10),
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (context, index) => const SizedBox(width: 15),
                      itemBuilder: (context, index) {
                        return const MedicalCenterCard();
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            const SizedBox(height: 30),
            CircleAvatar(
              radius: 26,
              backgroundColor: AppColors.white.withValues(alpha: 0.05),
              child: Assets.icons.checkShield.svg(height: 25),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Information shared via forms is\nencrypted and can only be viewed\nby those you share it with.',
                textAlign: TextAlign.center,
                style: AppTextStyle.bodyLarge.copyWith(color: AppColors.white, height: 1.5),
              ),
            ),
            SizedBox(height: 50 + MediaQuery.viewPaddingOf(context).bottom),
          ],
        ),
      ),
    );
  }
}

enum Categories {
  general('General'),
  heart('Heart'),
  dentist('Dentist'),
  skin('Skin'),
  stomach('Stomach'),
  lung('Lung'),
  bone('Bone'),
  etn('E.T.N');

  const Categories(this.name);
  final String name;
}

extension CategoriesX on Categories {
  Widget get icon => switch (this) {
    Categories.general => Assets.icons.stethoscope.svg(),
    Categories.heart => Assets.icons.heart.svg(),
    Categories.dentist => Assets.icons.teeth.svg(),
    Categories.skin => Assets.icons.dermis.svg(),
    Categories.stomach => Assets.icons.stomach.svg(),
    Categories.lung => Assets.icons.lungs.svg(),
    Categories.bone => Assets.icons.joint.svg(),
    Categories.etn => Assets.icons.ear.svg(),
  };
}
