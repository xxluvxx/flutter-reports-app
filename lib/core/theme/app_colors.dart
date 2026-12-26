import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const background = Color(0xFFF7F8FA);
  static const surface = Colors.white;
  static const iconBox = Color(0xFFF2F3F5);
  static const backButton = Color(0xFFE6E8EC);
  static const divider = Color(0xFFEDEEF1);

  static const textPrimary = Color(0xFF011F41);
  static const textSecondary = Color(0xFF99A3B0);

  static const orange = Color(0xFFFF922B);
  static const orangeDark = Color(0xFFFA6505);
  static const emojiBox = Color(0xFFFFF2E5);

  static const green = Color(0xFF2ACB97);
  static const greenLight = Color(0xFFBDF8E3);
  static const red = Color(0xFFF04848);
  static const redLight = Color(0xFFFFDADA);

  static const primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [orange, orangeDark],
  );
}
