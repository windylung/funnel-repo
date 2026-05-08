// CatalogCard — Search 탭에서 Funnel 1개를 표시하는 카드.
// 카탈로그 / 커스텀 양쪽 모두에서 사용.
//
// 우측 액션:
//  - 둘러보기 탭(catalog): "추가/추가됨" 토글 + 좌측 ⋯ 메뉴(복제)
//  - 내 Funnel 탭(custom): ⋯ 메뉴(편집/복제/삭제)

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/funnel.dart';
import '../../../state/my_funnels_controller.dart';

class CatalogCard extends StatelessWidget {
  const CatalogCard({
    super.key,
    required this.funnel,
    required this.controller,
    required this.onMore,
    this.showAddButton = true,
  });

  final Funnel funnel;
  final MyFunnelsController controller;
  final VoidCallback onMore;
  final bool showAddButton;

  @override
  Widget build(BuildContext context) {
    final platforms = funnel.blocks
        .map((b) => b.platform)
        .where((p) => p.isNotEmpty)
        .toSet()
        .toList();

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final isAdded = controller.contains(funnel.id);

        return Container(
          margin: const EdgeInsets.only(bottom: AppTokens.s3),
          decoration: BoxDecoration(
            color: AppColors.fgA04,
            borderRadius: AppTokens.brLg,
            border: AppTokens.bevelTopBorder,
            boxShadow: AppTokens.cardShadow,
          ),
          padding: const EdgeInsets.all(AppTokens.cardPadding),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            funnel.name,
                            style: AppTypography.h6(AppColors.fg),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (funnel.isCustom) ...[
                          const SizedBox(width: AppTokens.s2),
                          _MyBadge(),
                        ],
                      ],
                    ),
                    const SizedBox(height: AppTokens.s1),
                    Text(
                      funnel.subtitle,
                      style: AppTypography.bodySm(AppColors.fg2),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (platforms.isNotEmpty) ...[
                      const SizedBox(height: AppTokens.s3),
                      Wrap(
                        spacing: AppTokens.s2,
                        runSpacing: AppTokens.s1,
                        children: platforms
                            .take(4)
                            .map((p) => _PlatformChip(label: p))
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: AppTokens.s2),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: onMore,
                    child: Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.more_horiz,
                        color: AppColors.fg2,
                        size: 20,
                      ),
                    ),
                  ),
                  if (showAddButton) ...[
                    const SizedBox(height: AppTokens.s2),
                    _AddButton(
                      isAdded: isAdded,
                      onTap: () => isAdded
                          ? controller.remove(funnel.id)
                          : controller.addExisting(funnel.id),
                    ),
                  ],
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MyBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppTokens.s2, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.emberA20,
        borderRadius: AppTokens.brPill,
      ),
      child: Text('MY', style: AppTypography.eyebrow(AppColors.accent)),
    );
  }
}

class _PlatformChip extends StatelessWidget {
  const _PlatformChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTokens.s2,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: AppColors.fgA08,
        borderRadius: AppTokens.brPill,
      ),
      child: Text(label, style: AppTypography.caption(AppColors.fg2)),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.isAdded, required this.onTap});

  final bool isAdded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(
          horizontal: AppTokens.s3,
          vertical: AppTokens.s2,
        ),
        decoration: BoxDecoration(
          color: isAdded ? AppColors.emberA20 : AppColors.accent,
          borderRadius: AppTokens.brPill,
          border:
              isAdded ? Border.all(color: AppColors.accent, width: 1) : null,
        ),
        child: Text(
          isAdded ? '추가됨' : '추가',
          style: AppTypography.caption(
            isAdded ? AppColors.accent : AppColors.paper,
          ),
        ),
      ),
    );
  }
}
