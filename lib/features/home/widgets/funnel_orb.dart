/// FunnelOrb — 디자인 시스템 시그니처 오브 (ember glow)
/// 출처: funnel-design-system/project/ui_kits/funnel-mobile/Primitives.jsx (Orb 컴포넌트)
///       funnel-design-system/project/colors_and_type.css (.funnel-orb)
///
/// 세 겹의 방사형 그라디언트 + 점진적 블러:
///   Shape 1 (outer halo): scale 1.1, blur = size × 0.32
///   Shape 2 (mid orange):  scale 0.85, blur = size × 0.20
///   Shape 3 (core yellow): scale 0.55, blur = size × 0.14

import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class FunnelOrb extends StatelessWidget {
  const FunnelOrb({super.key, this.size = 420, this.opacity = 1.0});

  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            _OrbLayer(
              size: size,
              scale: 1.1,
              blur: size * 0.32,
              gradient: const RadialGradient(
                colors: [AppColors.ember500, AppColors.ember700, Colors.transparent],
                stops: [0.0, 0.55, 0.75],
              ),
              opacity: 0.95,
            ),
            _OrbLayer(
              size: size,
              scale: 0.85,
              blur: size * 0.20,
              gradient: const RadialGradient(
                colors: [AppColors.ember400, AppColors.ember700, Colors.transparent],
                stops: [0.0, 0.60, 0.80],
              ),
            ),
            _OrbLayer(
              size: size,
              scale: 0.55,
              blur: size * 0.14,
              gradient: const RadialGradient(
                colors: [AppColors.ember200, AppColors.ember400, Colors.transparent],
                stops: [0.0, 0.50, 0.75],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrbLayer extends StatelessWidget {
  const _OrbLayer({
    required this.size,
    required this.scale,
    required this.blur,
    required this.gradient,
    this.opacity = 1.0,
  });

  final double size;
  final double scale;
  final double blur;
  final RadialGradient gradient;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: ImageFiltered(
        imageFilter: ImageFilter.blur(sigmaX: blur, sigmaY: blur, tileMode: TileMode.decal),
        child: Opacity(
          opacity: opacity,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: gradient,
            ),
          ),
        ),
      ),
    );
  }
}
