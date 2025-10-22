import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../core/themes/theme.dart';
import '../../gen/assets.gen.dart';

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
      body: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Column(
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
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppStyle.appPaddingVal,
                ),
                child: Column(
                  children: [
                    TextField(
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
                        // suffixIconConstraints: const BoxConstraints(maxHeight: 16),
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
                                const CircleAvatar(
                                  radius: 18,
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
                    ...List.generate(3, (index) => const DoctorCard()),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DoctorCard extends StatelessWidget {
  const DoctorCard({
    super.key,
  });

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
                const CircleAvatar(),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'White Mond',
                        style: AppTextStyle.buttonLarge,
                      ),
                      const Text('Neurologist | 15 Years'),
                      const Text.rich(
                        TextSpan(
                          text: '4.9 ',
                          children: [
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Icon(
                                Icons.star_rate_rounded,
                                size: 18,
                                color: AppColors.orange,
                              ),
                            ),
                            TextSpan(text: ' 440 Reviews'),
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
              Text(
                'See All',
              ),
              Icon(Icons.keyboard_arrow_right),
            ],
          ),
        ),
      ],
    );
  }
}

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
