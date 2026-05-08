// Funnel 로고 위젯 — 디자인 시스템 logo.svg 재현
// 출처: funnel-design-system/project/assets/logo.svg (viewBox 120×32)
//
// 마크 구조 (viewBox 32×32 기준):
//   Bar1: x=2  y=6  w=28 h=3 rx=1.5  opacity 1.0
//   Bar2: x=6  y=14 w=20 h=3 rx=1.5  opacity 0.8
//   Bar3: x=11 y=22 w=10 h=3 rx=1.5  opacity 0.6
// 그라디언트: ember200 → ember400 → ember500 (topLeft → bottomRight)

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class FunnelLogo extends StatelessWidget {
  const FunnelLogo({super.key, this.markSize = 28});

  final double markSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _FunnelMark(size: markSize),
        const SizedBox(width: 10),
        Text(
          'Funnel',
          style: GoogleFonts.inter(
            fontSize: markSize * (20 / 28),
            fontWeight: FontWeight.w600,
            letterSpacing: markSize * (20 / 28) * -0.02,
            color: AppColors.fg,
            height: 1.0,
          ),
        ),
      ],
    );
  }
}

class _FunnelMark extends StatelessWidget {
  const _FunnelMark({required this.size});

  final double size;

  static const _gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.ember200, AppColors.ember400, AppColors.ember500],
    stops: [0.0, 0.55, 1.0],
  );

  Widget _bar(double widthFraction, double opacity) => Opacity(
        opacity: opacity,
        child: Container(
          width: size * widthFraction,
          height: size * (3 / 32),
          decoration: BoxDecoration(
            gradient: _gradient,
            borderRadius: BorderRadius.circular(size * (1.5 / 32)),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _bar(28 / 32, 1.0),
            SizedBox(height: size * (5 / 32)),
            _bar(20 / 32, 0.8),
            SizedBox(height: size * (5 / 32)),
            _bar(10 / 32, 0.6),
          ],
        ),
      ),
    );
  }
}
