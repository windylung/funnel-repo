// OrbConfig — 오브 하나의 시각 상태 (색상·위치·스케일)
// lerp()로 두 상태 사이를 선형 보간 → 스와이프 애니메이션
//
// 레이어별 오프셋 (-1.0 ~ +1.0, 오브 반지름 기준):
//   midDx/midDy   : Shape 2 (중간 오렌지) 의 중앙 대비 오프셋
//   coreDx/coreDy : Shape 3 (노란 코어) 의 중앙 대비 오프셋
//   → 퍼널마다 다른 값을 주면 스와이프 동안 안쪽 코어가 살짝 미끄러지는 패럴랙스 효과.

import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class OrbConfig {
  const OrbConfig({
    required this.outer1,
    required this.outer2,
    required this.mid1,
    required this.mid2,
    required this.core1,
    required this.core2,
    required this.dx, // -1.0(좌) ~ 1.0(우), 화면 너비 절반 기준
    required this.dy, // -1.0(상) ~ 1.0(하), 화면 높이 절반 기준
    this.scale = 1.0,
    this.opacity = 0.65,
    this.midDx = 0.0,
    this.midDy = 0.0,
    this.coreDx = 0.0,
    this.coreDy = 0.0,
  });

  final Color outer1;
  final Color outer2;
  final Color mid1;
  final Color mid2;
  final Color core1;
  final Color core2;

  // 오브 전체의 화면 위치
  final double dx;
  final double dy;

  // 오브 자체의 크기/투명도
  final double scale;
  final double opacity;

  // 레이어별 오프셋
  final double midDx;
  final double midDy;
  final double coreDx;
  final double coreDy;

  OrbConfig copyWith({
    Color? outer1,
    Color? outer2,
    Color? mid1,
    Color? mid2,
    Color? core1,
    Color? core2,
    double? dx,
    double? dy,
    double? scale,
    double? opacity,
    double? midDx,
    double? midDy,
    double? coreDx,
    double? coreDy,
  }) =>
      OrbConfig(
        outer1: outer1 ?? this.outer1,
        outer2: outer2 ?? this.outer2,
        mid1: mid1 ?? this.mid1,
        mid2: mid2 ?? this.mid2,
        core1: core1 ?? this.core1,
        core2: core2 ?? this.core2,
        dx: dx ?? this.dx,
        dy: dy ?? this.dy,
        scale: scale ?? this.scale,
        opacity: opacity ?? this.opacity,
        midDx: midDx ?? this.midDx,
        midDy: midDy ?? this.midDy,
        coreDx: coreDx ?? this.coreDx,
        coreDy: coreDy ?? this.coreDy,
      );

  static OrbConfig lerp(OrbConfig a, OrbConfig b, double t) {
    return OrbConfig(
      outer1:  Color.lerp(a.outer1, b.outer1, t)!,
      outer2:  Color.lerp(a.outer2, b.outer2, t)!,
      mid1:    Color.lerp(a.mid1,   b.mid1,   t)!,
      mid2:    Color.lerp(a.mid2,   b.mid2,   t)!,
      core1:   Color.lerp(a.core1,  b.core1,  t)!,
      core2:   Color.lerp(a.core2,  b.core2,  t)!,
      dx:      lerpDouble(a.dx,      b.dx,      t)!,
      dy:      lerpDouble(a.dy,      b.dy,      t)!,
      scale:   lerpDouble(a.scale,   b.scale,   t)!,
      opacity: lerpDouble(a.opacity, b.opacity, t)!,
      midDx:   lerpDouble(a.midDx,   b.midDx,   t)!,
      midDy:   lerpDouble(a.midDy,   b.midDy,   t)!,
      coreDx:  lerpDouble(a.coreDx,  b.coreDx,  t)!,
      coreDy:  lerpDouble(a.coreDy,  b.coreDy,  t)!,
    );
  }
}

// ── 퍼널별 오브 테마 ─────────────────────────────────────────────

abstract final class FunnelOrbThemes {
  /// RM Funnel — 따뜻한 앰버, 좌상단
  /// 노란 코어를 오브 중앙에서 우하단으로 살짝 흘려 일출 같은 느낌.
  static const rm = OrbConfig(
    outer1: AppColors.ember500,
    outer2: AppColors.ember700,
    mid1:   AppColors.ember400,
    mid2:   AppColors.ember700,
    core1:  AppColors.ember200,
    core2:  AppColors.ember400,
    dx: -0.22,
    dy: -0.58,
    scale: 1.0,
    opacity: 0.65,
    midDx: 0.06,
    midDy: 0.10,
    coreDx: 0.18,
    coreDy: 0.26,
  );

  /// Runner Funnel — 강렬한 레드-오렌지, 우상단
  /// 노란 코어가 좌상단으로 솟아 보이는 동적인 구도.
  static const runner = OrbConfig(
    outer1: AppColors.ember600,
    outer2: AppColors.ember900,
    mid1:   AppColors.ember500,
    mid2:   AppColors.ember800,
    core1:  AppColors.ember300,
    core2:  AppColors.ember600,
    dx: 0.20,
    dy: -0.44,
    scale: 1.18,
    opacity: 0.70,
    midDx: -0.08,
    midDy: -0.06,
    coreDx: -0.22,
    coreDy: -0.18,
  );

  /// fallback — 등록되지 않은 퍼널용 기본값
  static const fallback = rm;

  /// custom Funnel은 ID를 해시해 5개 프리셋 중 하나로 매핑.
  /// → 사용자가 만든 Funnel도 카탈로그처럼 다양한 배경을 갖게 된다.
  static const _customPresets = <OrbConfig>[
    OrbConfig(
      outer1: AppColors.ember500,
      outer2: AppColors.ember800,
      mid1:   AppColors.ember400,
      mid2:   AppColors.ember700,
      core1:  AppColors.ember200,
      core2:  AppColors.ember400,
      dx: -0.10,
      dy: -0.50,
      scale: 1.05,
      opacity: 0.65,
      midDx: 0.05,
      midDy: -0.04,
      coreDx: 0.12,
      coreDy: -0.10,
    ),
    OrbConfig(
      outer1: AppColors.ember600,
      outer2: AppColors.ember900,
      mid1:   AppColors.ember500,
      mid2:   AppColors.ember800,
      core1:  AppColors.ember300,
      core2:  AppColors.ember500,
      dx: 0.10,
      dy: -0.55,
      scale: 1.10,
      opacity: 0.68,
      midDx: -0.06,
      midDy: 0.10,
      coreDx: -0.16,
      coreDy: 0.22,
    ),
    OrbConfig(
      outer1: AppColors.ember400,
      outer2: AppColors.ember700,
      mid1:   AppColors.ember300,
      mid2:   AppColors.ember600,
      core1:  AppColors.ember100,
      core2:  AppColors.ember300,
      dx: -0.30,
      dy: -0.30,
      scale: 0.95,
      opacity: 0.62,
      midDx: 0.10,
      midDy: 0.06,
      coreDx: 0.24,
      coreDy: 0.14,
    ),
    OrbConfig(
      outer1: AppColors.ember500,
      outer2: AppColors.ember900,
      mid1:   AppColors.ember500,
      mid2:   AppColors.ember800,
      core1:  AppColors.ember200,
      core2:  AppColors.ember500,
      dx: 0.28,
      dy: -0.20,
      scale: 1.20,
      opacity: 0.68,
      midDx: -0.10,
      midDy: 0.12,
      coreDx: -0.20,
      coreDy: 0.28,
    ),
    OrbConfig(
      outer1: AppColors.ember600,
      outer2: AppColors.ember800,
      mid1:   AppColors.ember400,
      mid2:   AppColors.ember700,
      core1:  AppColors.ember200,
      core2:  AppColors.ember400,
      dx: 0.0,
      dy: -0.62,
      scale: 1.10,
      opacity: 0.66,
      midDx: 0.0,
      midDy: 0.10,
      coreDx: 0.0,
      coreDy: 0.24,
    ),
  ];

  /// 퍼널 ID → OrbConfig
  static OrbConfig forId(String id) => switch (id) {
        'rm' => rm,
        'runner' => runner,
        _ => _presetFor(id),
      };

  /// custom_xxx 등의 ID에 대해 안정적인(같은 ID는 같은 결과) 프리셋 매핑.
  static OrbConfig _presetFor(String id) {
    if (id.isEmpty) return fallback;
    int hash = 0;
    for (final code in id.codeUnits) {
      hash = (hash * 31 + code) & 0x7fffffff;
    }
    return _customPresets[hash % _customPresets.length];
  }
}
