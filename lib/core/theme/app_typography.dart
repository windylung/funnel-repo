/// 타이포그래피 토큰
/// 출처: funnel-design-system/project/colors_and_type.css
///
/// 원본 폰트: Geist (sans), Geist Mono
/// Google Fonts 대체: Inter (sans), JetBrains Mono
/// — Geist와 Inter는 같은 Vercel 계열 sans-serif 계보.
///   시각적으로 거의 동일하며 x-height, 행간이 유사.
///
/// CSS var         → Flutter                              값
/// --t-eyebrow     → sizeEyebrow                         11px
/// --t-caption     → sizeCaption                         12px
/// --t-body-sm     → sizeBodySm                          14px
/// --t-body        → sizeBody                            16px
/// --t-body-lg     → sizeBodyLg                          18px
/// --t-h6          → sizeH6                              20px
/// --t-h5          → sizeH5                              24px
/// --t-h4          → sizeH4                              32px
/// --lh-tight      → lhTight                             1.05
/// --lh-snug       → lhSnug                              1.18
/// --lh-normal     → lhNormal                            1.40
/// --lh-relaxed    → lhRelaxed                           1.55
/// --tr-eyebrow    → 0.16em (= fontSize × 0.16)
/// --tr-heading    → -0.01em (= fontSize × -0.01)
/// --tr-display    → -0.02em (= fontSize × -0.02)
/// --w-medium      → FontWeight.w500
/// --w-semibold    → FontWeight.w600

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

abstract final class AppTypography {
  // ── 크기 ──
  static const double sizeEyebrow = 11;
  static const double sizeCaption = 12;
  static const double sizeBodySm  = 14;
  static const double sizeBody    = 16;
  static const double sizeBodyLg  = 18;
  static const double sizeH6      = 20;
  static const double sizeH5      = 24;
  static const double sizeH4      = 32;
  static const double sizeH3      = 40;

  // ── 행간 ──
  static const double lhTight   = 1.05;
  static const double lhSnug    = 1.18;
  static const double lhNormal  = 1.40;
  static const double lhRelaxed = 1.55;

  // ── 굵기 ──
  static const FontWeight wLight    = FontWeight.w300;
  static const FontWeight wRegular  = FontWeight.w400;
  static const FontWeight wMedium   = FontWeight.w500;
  static const FontWeight wSemibold = FontWeight.w600;
  static const FontWeight wBold     = FontWeight.w700;

  // ── 프리빌트 스타일 ──

  /// 11px · medium · +0.16em tracking · uppercase 전용 (코드에서 TextCapitalization 적용)
  static TextStyle eyebrow([Color? color]) => GoogleFonts.inter(
    fontSize: sizeEyebrow,
    fontWeight: wMedium,
    letterSpacing: sizeEyebrow * 0.16,
    color: color ?? AppColors.fg2,
    height: lhNormal,
  );

  /// 12px · regular · caption / muted
  static TextStyle caption([Color? color]) => GoogleFonts.inter(
    fontSize: sizeCaption,
    fontWeight: wRegular,
    color: color ?? AppColors.fg2,
    height: lhRelaxed,
  );

  /// 14px · regular · body small (설명, 1줄 ellipsis)
  static TextStyle bodySm([Color? color]) => GoogleFonts.inter(
    fontSize: sizeBodySm,
    fontWeight: wRegular,
    color: color ?? AppColors.fg1,
    height: lhNormal,
  );

  /// 16px · regular · body
  static TextStyle body([Color? color]) => GoogleFonts.inter(
    fontSize: sizeBody,
    fontWeight: wRegular,
    color: color ?? AppColors.fg1,
    height: lhRelaxed,
  );

  /// 18px · medium · body large
  static TextStyle bodyLg([Color? color]) => GoogleFonts.inter(
    fontSize: sizeBodyLg,
    fontWeight: wMedium,
    color: color ?? AppColors.fg,
    height: lhNormal,
  );

  /// 20px · semibold · h6 (카드 제목)
  static TextStyle h6([Color? color]) => GoogleFonts.inter(
    fontSize: sizeH6,
    fontWeight: wSemibold,
    letterSpacing: sizeH6 * -0.01,
    color: color ?? AppColors.fg,
    height: lhSnug,
  );

  /// 24px · semibold · h5
  static TextStyle h5([Color? color]) => GoogleFonts.inter(
    fontSize: sizeH5,
    fontWeight: wSemibold,
    letterSpacing: sizeH5 * -0.01,
    color: color ?? AppColors.fg,
    height: lhSnug,
  );

  /// 32px · semibold · h4 (Funnel 제목)
  static TextStyle h4([Color? color]) => GoogleFonts.inter(
    fontSize: sizeH4,
    fontWeight: wSemibold,
    letterSpacing: sizeH4 * -0.01,
    color: color ?? AppColors.fg,
    height: lhSnug,
  );

  /// mono 태그/칩 — Geist Mono 대체: JetBrains Mono
  static TextStyle mono([Color? color]) => GoogleFonts.jetBrainsMono(
    fontSize: sizeEyebrow,
    fontWeight: wMedium,
    color: color ?? AppColors.fg1,
    height: lhNormal,
  );
}
