import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  
  static const Color cream = Color(0xFFFFF8E7);
  static const Color warmWhite = Color(0xFFFFFEF9);
  static const Color parchment = Color(0xFFF5E6D3);
  static const Color cloverGreen = Color(0xFF7CB518);
  static const Color ladybugRed = Color(0xFFE63946);
  static const Color butterflyBlue = Color(0xFF90B4CE);
  static const Color honeyGold = Color(0xFFFFB627);
  static const Color lavender = Color(0xFFC8A2C8);
  static const Color rosyPink = Color(0xFFFFB5BA);
  static const Color kraft = Color(0xFFC9B99A);
  static const Color warmGray = Color(0xFF9C8E7E);
  static const Color inkBrown = Color(0xFF4A3728);
  static const Color starYellow = Color(0xFFFFD93D);
  static const Color starGlow = Color(0xFFFFF3B0);
}

class WhimsicalTheme {
  WhimsicalTheme._();
  
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.cream,
      
      colorScheme: const ColorScheme.light(
        primary: AppColors.cloverGreen,
        secondary: AppColors.honeyGold,
        surface: AppColors.warmWhite,
        error: AppColors.ladybugRed,
        onPrimary: Colors.white,
        onSecondary: AppColors.inkBrown,
        onSurface: AppColors.inkBrown,
      ),
      
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.cream,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.inkBrown,
        ),
        iconTheme: IconThemeData(color: AppColors.inkBrown),
      ),
    );
  }
}