/// Flutter ThemeData — 디자인 시스템 토큰으로 전부 채움
/// 위젯에서 Color() 또는 TextStyle() 직접 하드코딩 금지.
/// 모든 색은 colorScheme.*, 모든 텍스트는 textTheme.* 또는 AppTypography.* 사용.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_tokens.dart';
import 'app_typography.dart';

abstract final class AppTheme {
  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bg,

      // ── colorScheme ──
      colorScheme: const ColorScheme.dark(
        surface: AppColors.bg,
        surfaceContainerHighest: AppColors.bg1,
        primary: AppColors.accent,
        primaryContainer: AppColors.emberA20,
        secondary: AppColors.accentHot,
        onSurface: AppColors.fg,
        onSurfaceVariant: AppColors.fg2,
        onPrimary: AppColors.paper,
        outline: AppColors.fgA12,
        outlineVariant: AppColors.fgA08,
        error: AppColors.danger,
      ),

      // ── textTheme ──
      textTheme: TextTheme(
        displayLarge:   AppTypography.h4(AppColors.fg),
        headlineLarge:  AppTypography.h4(AppColors.fg),
        headlineMedium: AppTypography.h5(AppColors.fg),
        headlineSmall:  AppTypography.h6(AppColors.fg),
        bodyLarge:      AppTypography.bodyLg(AppColors.fg1),
        bodyMedium:     AppTypography.body(AppColors.fg1),
        bodySmall:      AppTypography.bodySm(AppColors.fg2),
        labelLarge:     AppTypography.eyebrow(AppColors.fg2),
        labelSmall:     AppTypography.caption(AppColors.fg3),
      ),

      // ── AppBar ──
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        titleTextStyle: AppTypography.h6(AppColors.fg),
        iconTheme: const IconThemeData(color: AppColors.fg2),
      ),

      // ── SnackBar ──
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.bg1,
        contentTextStyle: AppTypography.bodySm(AppColors.fg),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.rMd),
        ),
        elevation: 4,
      ),

      // ── Icon ──
      iconTheme: const IconThemeData(
        color: AppColors.fg2,
        size: 20,
      ),
    );
  }
}
