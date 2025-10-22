import 'package:flutter/material.dart';

import 'core/themes/theme.dart';
import 'presentation/medical_center/medical_center_page.dart';

void main() => runApp(const MainApp());

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(0.85)),
        child: const MedicalCenterPage(),
      ),
    );
  }
}
