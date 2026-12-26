import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static final light = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.orange,
      primary: AppColors.orangeDark,
      surface: AppColors.surface,
    ),
    scaffoldBackgroundColor: AppColors.background,
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.surface,
      dragHandleColor: AppColors.backButton,
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.textPrimary,
    ),
  );
}
