/// 스페이싱·반경·그림자 토큰
/// 출처: funnel-design-system/project/colors_and_type.css
///
/// CSS var      → Dart constant   value
/// --s-1        → AppTokens.s1    4px
/// --s-2        → AppTokens.s2    8px
/// --s-3        → AppTokens.s3    12px
/// --s-4        → AppTokens.s4    16px
/// --s-5        → AppTokens.s5    24px
/// --s-6        → AppTokens.s6    32px
/// --s-7        → AppTokens.s7    48px
/// --r-xs       → AppTokens.rXs   6px
/// --r-sm       → AppTokens.rSm   10px
/// --r-md       → AppTokens.rMd   16px
/// --r-lg       → AppTokens.rLg   24px  ← 카드 radius
/// --r-xl       → AppTokens.rXl   32px
/// --r-pill     → AppTokens.rPill 999px
/// --shadow-sm  → AppTokens.shadowSm
/// --shadow-md  → AppTokens.shadowMd
/// --shadow-lg  → AppTokens.shadowLg  (ember glow)
/// --bevel-top  → AppTokens.bevelTopBorder  (inset top highlight)

import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract final class AppTokens {
  // ── 스페이싱 (8px base) ──
  static const double s1  = 4;
  static const double s2  = 8;
  static const double s3  = 12;
  static const double s4  = 16;
  static const double s5  = 24;
  static const double s6  = 32;
  static const double s7  = 48;
  static const double s8  = 64;

  // ── 카드 내부 패딩 (디자인 Primitives.jsx: padding: 18) ──
  static const double cardPadding = 18;

  // ── 반경 ──
  static const double rXs   = 6;
  static const double rSm   = 10;
  static const double rMd   = 16;
  static const double rLg   = 24;
  static const double rXl   = 32;
  static const double r2xl  = 40;
  static const double rPill = 999;

  static const BorderRadius brXs   = BorderRadius.all(Radius.circular(rXs));
  static const BorderRadius brSm   = BorderRadius.all(Radius.circular(rSm));
  static const BorderRadius brMd   = BorderRadius.all(Radius.circular(rMd));
  static const BorderRadius brLg   = BorderRadius.all(Radius.circular(rLg));
  static const BorderRadius brXl   = BorderRadius.all(Radius.circular(rXl));
  static const BorderRadius brPill = BorderRadius.all(Radius.circular(rPill));

  // ── 그림자 ──
  // --shadow-sm: 0 2px 8px -2px rgba(0,0,0,0.4)
  static const List<BoxShadow> shadowSm = [
    BoxShadow(
      color: Color(0x66000000),
      blurRadius: 8,
      offset: Offset(0, 2),
      spreadRadius: -2,
    ),
  ];

  // --shadow-md: 0 8px 24px -8px rgba(0,0,0,0.5)
  static const List<BoxShadow> shadowMd = [
    BoxShadow(
      color: Color(0x80000000),
      blurRadius: 24,
      offset: Offset(0, 8),
      spreadRadius: -8,
    ),
  ];

  // --shadow-lg: 0 24px 60px -20px emberA35
  static const List<BoxShadow> shadowLg = [
    BoxShadow(
      color: AppColors.emberA35,
      blurRadius: 60,
      offset: Offset(0, 24),
      spreadRadius: -20,
    ),
  ];

  // --bevel-top: inset 0 1px 0 rgba(255,255,255,0.06)
  // Flutter는 inset 박스섀도우 미지원 → top border로 근사
  // rgba(255,255,255,0.06) = 0x0F
  static const Border bevelTopBorder = Border(
    top: BorderSide(color: Color(0x0FFFFFFF), width: 1),
  );

  // 카드 그림자: bevel-top + shadow-md 조합
  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color(0x80000000),
      blurRadius: 24,
      offset: Offset(0, 8),
      spreadRadius: -8,
    ),
  ];

  // 카드 간격
  static const double cardGap = s3;  // 12px

  // 좌우 페이지 패딩
  static const double pagePadding = 22;
}
