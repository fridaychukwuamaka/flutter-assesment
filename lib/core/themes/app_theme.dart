part of 'theme.dart';

class AppTheme {
  static IconThemeData iconTheme = const IconThemeData(
    color: AppColors.black,
    applyTextScaling: true,
    size: 24,
  );

  static final ThemeData light = ThemeData(
    brightness: Brightness.light,
    fontFamily: FontFamily.publicSans,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      onPrimary: AppColors.white,
      surface: AppColors.white,
      onSurface: AppColors.black,
    ),
    iconTheme: iconTheme,
    cardTheme: CardThemeData(
      // color: AppColors.backgroundSecondary,
      elevation: 0,
      shape: AppStyle.cardBorder,
      margin: EdgeInsets.zero,
    ),
    chipTheme: ChipThemeData(
      labelStyle: AppTextStyle.bodySmall.copyWith(
        // color: AppColors.textSecondary,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
      side: BorderSide.none,
      // backgroundColor: AppColors.backgroundSecondary,
    ),
    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      titleTextStyle: AppTextStyle.bodyMedium.copyWith(
        // color: AppColors.text,
        fontFamily: FontFamily.publicSans,
      ),
      subtitleTextStyle: AppTextStyle.bodySmall.copyWith(
        // color: AppColors.textSecondary,
        fontFamily: FontFamily.publicSans,
      ),
      controlAffinity: ListTileControlAffinity.leading,
      // minVerticalPadding: 0,
      horizontalTitleGap: 0,
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
      // checkColor: WidgetStateProperty.all(AppColors.background),
      // fillColor: WidgetStateProperty.resolveWith(
      //   (states) {
      //     if (states.contains(WidgetState.selected)) {
      //       return AppColors.text;
      //     }
      //     return Colors.transparent;
      //   },
      // ),
    ),
    bottomAppBarTheme: const BottomAppBarThemeData(
      // color: AppColors.backgroundSecondary,
    ),
    appBarTheme: AppBarTheme(
      titleTextStyle: AppTextStyle.buttonLarge.copyWith(
        fontFamily: FontFamily.publicSans,
        color: AppColors.white,
      ),
      // iconTheme: iconTheme.copyWith(color: AppColors.text),
      centerTitle: true,
      backgroundColor: AppColors.primary,
    ),
    badgeTheme: const BadgeThemeData(
      // backgroundColor: AppColors.text,
      // textColor: AppColors.text,
    ),
    dividerTheme: const DividerThemeData(
      thickness: 1,
      // color: AppColors.backgroundBorder,
      space: 1,
    ),
    useMaterial3: true,
    textTheme: TextTheme(
      displayLarge: AppTextStyle.displayLarge,
      displayMedium: AppTextStyle.displayMedium,
      displaySmall: AppTextStyle.displaySmall,
      headlineLarge: AppTextStyle.headlineLarge,
      headlineMedium: AppTextStyle.headlineMedium,
      headlineSmall: AppTextStyle.headlineSmall,
      titleLarge: AppTextStyle.titleLarge,
      titleMedium: AppTextStyle.titleMedium,
      titleSmall: AppTextStyle.titleSmall,
      bodyLarge: AppTextStyle.bodyLarge,
      bodyMedium: AppTextStyle.bodyMedium,
      bodySmall: AppTextStyle.bodySmall,
    ),
  );
}
