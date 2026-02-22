import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

/// Text theme centralizado — sem hardcode nos widgets.
class AppTextTheme {
  AppTextTheme._();

  static TextTheme get textTheme {
    final base = GoogleFonts.poppinsTextTheme();
    return TextTheme(
      displayLarge: base.displayLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.onSurface,
      ),
      displayMedium: base.displayMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.onSurface,
      ),
      displaySmall: base.displaySmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      ),
      headlineLarge: base.headlineLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      ),
      headlineMedium: base.headlineMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      ),
      headlineSmall: base.headlineSmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontWeight: FontWeight.w500,
        color: AppColors.onSurface,
      ),
      titleSmall: base.titleSmall?.copyWith(
        fontWeight: FontWeight.w500,
        color: AppColors.onSurface,
      ),
      bodyLarge: base.bodyLarge?.copyWith(
        color: AppColors.onSurface,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        color: AppColors.onSurface,
      ),
      bodySmall: base.bodySmall?.copyWith(
        color: AppColors.onSurfaceVariant,
      ),
      labelLarge: base.labelLarge?.copyWith(
        fontWeight: FontWeight.w500,
        color: AppColors.onSurface,
      ),
      labelMedium: base.labelMedium?.copyWith(
        color: AppColors.onSurfaceVariant,
      ),
      labelSmall: base.labelSmall?.copyWith(
        color: AppColors.onSurfaceVariant,
      ),
    );
  }

  /// Estilo para preço em destaque.
  static TextStyle get priceStyle => GoogleFonts.poppins(
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
      );
}
