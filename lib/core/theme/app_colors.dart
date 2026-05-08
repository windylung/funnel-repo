/// 토큰 매핑 — 출처: funnel-design-system/project/colors_and_type.css
///
/// CSS var        → Dart constant                 hex
/// --bg-0         → AppColors.bg0                 #1A0400
/// --bg           → AppColors.bg                  #260600  ← 앱 배경
/// --bg-1         → AppColors.bg1                 #380A02  ← 카드/raised
/// --bg-2         → AppColors.bg2                 #4A1004  ← pressed/hover
/// --bg-3         → AppColors.bg3                 #5A1A08  ← divider
/// --fg           → AppColors.fg                  #F4ECE2  ← primary text
/// --fg-1         → AppColors.fg1                 #E5D9CA  ← secondary text
/// --fg-2         → AppColors.fg2                 #B8A89A  ← muted/eyebrow
/// --fg-3         → AppColors.fg3                 #847568  ← placeholder
/// --fg-4         → AppColors.fg4                 #4A3F36  ← separator
/// --paper        → AppColors.paper               #FAF6F0  ← light surface
/// --ember-200    → AppColors.ember200             #FFD43B  ← orb core (hot yellow)
/// --ember-300    → AppColors.ember300             #FFB000
/// --ember-400    → AppColors.ember400 (accentHot) #FF8A00 ← orb body (mid orange)
/// --ember-500    → AppColors.ember500 (accent)    #E84A0A ← signature accent
/// --ember-700    → AppColors.ember700             #8E1F02 ← orb outer
/// --fg-a-04      → AppColors.fgA04               rgba(244,236,226,0.04)
/// --fg-a-08      → AppColors.fgA08               rgba(244,236,226,0.08)
/// --fg-a-12      → AppColors.fgA12               rgba(244,236,226,0.12)
/// --fg-a-25      → AppColors.fgA25               rgba(244,236,226,0.25)
/// --ember-a-20   → AppColors.emberA20             rgba(232,74,10,0.20)
/// --ember-a-35   → AppColors.emberA35             rgba(232,74,10,0.35)
/// --bg-a-60      → AppColors.bgA60               rgba(38,6,0,0.60)
/// --bg-a-90      → AppColors.bgA90               rgba(38,6,0,0.90)

import 'package:flutter/material.dart';

abstract final class AppColors {
  // ── 배경 스케일 (warm dark "deep ember") ──
  static const Color bg0  = Color(0xFF1A0400);
  static const Color bg   = Color(0xFF260600);
  static const Color bg1  = Color(0xFF380A02);
  static const Color bg2  = Color(0xFF4A1004);
  static const Color bg3  = Color(0xFF5A1A08);

  // ── 텍스트 스케일 (warm white) ──
  static const Color fg   = Color(0xFFF4ECE2);
  static const Color fg1  = Color(0xFFE5D9CA);
  static const Color fg2  = Color(0xFFB8A89A);
  static const Color fg3  = Color(0xFF847568);
  static const Color fg4  = Color(0xFF4A3F36);

  // ── 라이트 서피스 (버튼 등) ──
  static const Color paper  = Color(0xFFFAF6F0);
  static const Color paper1 = Color(0xFFF0E8DC);
  static const Color ink    = Color(0xFF1A0400);

  // ── ember 액센트 램프 ──
  static const Color ember50  = Color(0xFFFFF4D9);
  static const Color ember100 = Color(0xFFFFE3A0);
  static const Color ember200 = Color(0xFFFFD43B);  // orb core: hot yellow
  static const Color ember300 = Color(0xFFFFB000);
  static const Color ember400 = Color(0xFFFF8A00);  // orb body: mid orange
  static const Color ember500 = Color(0xFFE84A0A);  // signature accent
  static const Color ember600 = Color(0xFFC03205);
  static const Color ember700 = Color(0xFF8E1F02);  // orb outer
  static const Color ember800 = Color(0xFF5A1004);
  static const Color ember900 = Color(0xFF380A02);

  // ── 시맨틱 별칭 ──
  static const Color accent     = ember500;
  static const Color accentHot  = ember400;
  static const Color accentGlow = ember200;
  static const Color positive   = Color(0xFF9BB04F);
  static const Color warning    = ember300;
  static const Color danger     = ember500;

  // ── 알파 유틸리티 ──
  // rgba(244,236,226, α) — fg 기반
  static const Color fgA04 = Color(0x0AF4ECE2);  // 0.04×255 ≈ 10
  static const Color fgA08 = Color(0x14F4ECE2);  // 0.08×255 ≈ 20
  static const Color fgA12 = Color(0x1FF4ECE2);  // 0.12×255 ≈ 31
  static const Color fgA25 = Color(0x40F4ECE2);  // 0.25×255 = 64
  static const Color fgA60 = Color(0x99F4ECE2);  // 0.60×255 ≈ 153

  // rgba(38,6,0, α) — bg 기반
  static const Color bgA60 = Color(0x99260600);
  static const Color bgA90 = Color(0xE6260600);

  // rgba(232,74,10, α) — ember 기반
  static const Color emberA20 = Color(0x33E84A0A);  // 0.20×255 ≈ 51
  static const Color emberA35 = Color(0x59E84A0A);  // 0.35×255 ≈ 89

  // secondary button: rgba(80,16,0,0.6)
  static const Color btnSecondary = Color(0x99501000);
}
