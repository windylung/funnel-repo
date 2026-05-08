// FunnelHeader — 화면 상단 헤더
// 구성: FunnelLogo → Funnel.name → subtitle
// 출처: funnel-design-system/project/assets/logo.svg, colors_and_type.css

import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/funnel.dart';
import 'funnel_logo.dart';

class FunnelHeader extends StatelessWidget {
  const FunnelHeader({super.key, required this.funnel});

  final Funnel funnel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppTokens.s5,
        bottom: AppTokens.s6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── 로고 (mark + wordmark) ──
          const FunnelLogo(markSize: 28),
          const SizedBox(height: AppTokens.s5),

          // ── Funnel 이름 (h4) ──
          Text(
            funnel.name,
            style: AppTypography.h4(AppColors.fg),
          ),
          const SizedBox(height: AppTokens.s1),

          // ── subtitle (body, fg1) ──
          Text(
            funnel.subtitle,
            style: AppTypography.body(AppColors.fg1),
          ),
        ],
      ),
    );
  }
}
