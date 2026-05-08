// 하단 퍼널 전환 바 — 스와이프 위치 표시 + 탭으로 페이지 이동

import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/funnel.dart';

/// 좌우 스와이프 `PageView`와 동기화되는 하단 상태 바.
class FunnelBottomPagerBar extends StatelessWidget {
  const FunnelBottomPagerBar({
    super.key,
    required this.funnels,
    required this.currentIndex,
    required this.onSelect,
  });

  final List<Funnel> funnels;
  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final bottomSafe = MediaQuery.paddingOf(context).bottom;

    return Material(
      color: AppColors.bg1,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.fgA08, width: 1),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(bottom: bottomSafe),
          child: SizedBox(
            height: 52,
            child: Row(
              children: [
                for (var index = 0; index < funnels.length; index++)
                  Expanded(
                    child: _FunnelTab(
                      label: _shortLabel(funnels[index]),
                      selected: index == currentIndex,
                      onTap: () => onSelect(index),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _shortLabel(Funnel funnel) {
    return funnel.name.replaceAll(' Funnel', '').trim();
  }
}

class _FunnelTab extends StatelessWidget {
  const _FunnelTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppTokens.s2),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTypography.bodySm(
                selected ? AppColors.fg : AppColors.fg3,
              ).copyWith(
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            const SizedBox(height: 6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              height: 3,
              width: selected ? 28 : 0,
              decoration: BoxDecoration(
                color: selected ? AppColors.accent : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
