import 'package:flutter/material.dart';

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
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppStyle.appPaddingVal,
          ),
          child: SizedBox(
            width: double.infinity,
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
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: Assets.icons.search.svg(
                      height: 13,
                      width: 13,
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
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(
                        color: AppColors.lightGrey,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
