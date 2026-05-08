/// FunnelHomePage — Funnel 콘텐츠 전용 (오브는 HomeTab이 일원 관리)
///
/// 레이아웃 (배경 투명):
///   Stack
///   ├─ 상태바 스크림 (상단 그라디언트)
///   └─ SafeArea > SingleChildScrollView
///       ├─ FunnelHeader
///       ├─ FunnelBlockCard × n
///       └─ 하단 안내

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/funnel.dart';
import 'widgets/funnel_header.dart';
import 'widgets/funnel_block_card.dart';

class FunnelHomePage extends StatelessWidget {
  const FunnelHomePage({
    super.key,
    required this.funnel,
    this.bottomContentInset = 0,
  });

  final Funnel funnel;

  /// 하단 인디케이터 등에 가리지 않도록 추가할 스크롤 하단 패딩.
  final double bottomContentInset;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ── 상태바 스크림 (상단 80px, 위→아래 페이드) ──
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 80,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.bgA90,
                  const Color(0x00260600),
                ],
              ),
            ),
          ),
        ),

        // ── 스크롤 콘텐츠 ──
        SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppTokens.pagePadding,
              0,
              AppTokens.pagePadding,
              bottomContentInset,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FunnelHeader(funnel: funnel),

                ...funnel.blocks.map(
                  (block) => Padding(
                    padding: const EdgeInsets.only(bottom: AppTokens.cardGap),
                    child: FunnelBlockCard(block: block),
                  ),
                ),

                const SizedBox(height: AppTokens.s5),
                Center(
                  child: Text(
                    '카드를 탭하면 해당 플랫폼이 열립니다.',
                    style: AppTypography.caption(AppColors.fg3),
                  ),
                ),
                const SizedBox(height: AppTokens.s6),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
