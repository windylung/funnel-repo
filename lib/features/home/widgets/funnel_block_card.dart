// FunnelBlockCard — 플랫폼 카드 1장
//
// 탭 영역 구조:
//   헤더(플랫폼·제목·설명) 탭 → block.url (플랫폼 검색)
//   아이템 Row 탭             → item.url  (개별 트랙/영상/책 직접 실행)
//   AnimatedScale 0.97 (--dur-micro 120ms)

import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/url_opener.dart';
import '../../../data/models/funnel_block.dart';
import '../../../data/models/block_item.dart';
import 'platform_icon.dart';

class FunnelBlockCard extends StatefulWidget {
  const FunnelBlockCard({super.key, required this.block});

  final FunnelBlock block;

  @override
  State<FunnelBlockCard> createState() => _FunnelBlockCardState();
}

class _FunnelBlockCardState extends State<FunnelBlockCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _pressed ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.fgA04,
          borderRadius: AppTokens.brLg,
          border: AppTokens.bevelTopBorder,
          boxShadow: AppTokens.cardShadow,
        ),
        padding: const EdgeInsets.all(AppTokens.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── 헤더 영역: 탭 → block.url ──
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) {
                setState(() => _pressed = false);
                openUrl(context, widget.block.url);
              },
              onTapCancel: () => setState(() => _pressed = false),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _IconChip(type: widget.block.type),
                      const SizedBox(width: AppTokens.s2),
                      Text(
                        widget.block.platform,
                        style: AppTypography.eyebrow(AppColors.fg2),
                      ),
                      const Spacer(),
                      const Icon(Icons.north_east, size: 16, color: AppColors.fg3),
                    ],
                  ),
                  const SizedBox(height: AppTokens.s3),
                  Text(widget.block.title, style: AppTypography.h6(AppColors.fg)),
                  const SizedBox(height: AppTokens.s1),
                  Text(
                    widget.block.description,
                    style: AppTypography.bodySm(AppColors.fg2),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // ── 구분선 ──
            const Padding(
              padding: EdgeInsets.symmetric(vertical: AppTokens.s3),
              child: Divider(color: AppColors.fgA08, thickness: 1, height: 1),
            ),

            // ── 아이템 목록: 각 Row 탭 → item.url ──
            ...widget.block.items.map(
              (item) => _ItemRow(item: item, fallbackUrl: widget.block.url),
            ),
          ],
        ),
      ),
    );
  }
}

// item.url이 있으면 해당 항목 직접 열기, 없으면 fallbackUrl
class _ItemRow extends StatelessWidget {
  const _ItemRow({required this.item, required this.fallbackUrl});

  final BlockItem item;
  final String fallbackUrl;

  @override
  Widget build(BuildContext context) {
    final targetUrl = item.url ?? fallbackUrl;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => openUrl(context, targetUrl),
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppTokens.s2),
        child: Row(
          children: [
            Expanded(
              child: Text(
                item.title,
                style: AppTypography.bodySm(AppColors.fg1),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: AppTokens.s3),
            Text(
              item.subtitle,
              style: AppTypography.caption(AppColors.fg3),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

// IconChip — 40×40 rounded-square + 브랜드 SVG 아이콘
class _IconChip extends StatelessWidget {
  const _IconChip({required this.type});

  final String type;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.btnSecondary,
        borderRadius: AppTokens.brMd,
        border: const Border(
          top: BorderSide(color: Color(0x0FFFFFFF), width: 1),
        ),
      ),
      child: Center(
        child: PlatformIcon(type: type, size: 22),
      ),
    );
  }
}
