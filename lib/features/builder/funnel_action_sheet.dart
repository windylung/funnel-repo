// FunnelActionSheet — Funnel 1개에 대한 컨텍스트 액션 (편집/복제/삭제)
//
// 카탈로그 Funnel: 복제만 노출
// custom Funnel:   편집 + 복제 + 삭제

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/funnel.dart';
import '../../state/my_funnels_controller.dart';
import 'funnel_editor_launcher.dart';

Future<void> showFunnelActionSheet(
  BuildContext context, {
  required Funnel funnel,
  required MyFunnelsController controller,
}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.bg1,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppTokens.rXl)),
    ),
    builder: (ctx) => _FunnelActionSheet(funnel: funnel, controller: controller),
  );
}

class _FunnelActionSheet extends StatelessWidget {
  const _FunnelActionSheet({
    required this.funnel,
    required this.controller,
  });

  final Funnel funnel;
  final MyFunnelsController controller;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTokens.pagePadding,
          vertical: AppTokens.s4,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.fgA25,
                  borderRadius: AppTokens.brPill,
                ),
              ),
            ),
            const SizedBox(height: AppTokens.s4),

            Text(funnel.name, style: AppTypography.h6(AppColors.fg)),
            const SizedBox(height: AppTokens.s1),
            Text(funnel.subtitle, style: AppTypography.bodySm(AppColors.fg2)),
            const SizedBox(height: AppTokens.s4),

            if (funnel.isCustom)
              _ActionTile(
                icon: Icons.edit_outlined,
                label: '편집',
                onTap: () async {
                  Navigator.of(context).pop();
                  await openFunnelEditor(
                    context,
                    controller: controller,
                    funnel: funnel,
                  );
                },
              ),

            _ActionTile(
              icon: Icons.copy_outlined,
              label: '복제해서 편집',
              onTap: () async {
                Navigator.of(context).pop();
                await openFunnelCloner(
                  context,
                  controller: controller,
                  source: funnel,
                );
              },
            ),

            if (funnel.isCustom)
              _ActionTile(
                icon: Icons.delete_outline,
                label: '삭제',
                color: AppColors.danger,
                onTap: () async {
                  Navigator.of(context).pop();
                  await _confirmAndDelete(context);
                },
              )
            else
              _ActionTile(
                icon: Icons.remove_circle_outline,
                label: controller.contains(funnel.id)
                    ? '내 홈에서 빼기'
                    : '내 홈에 추가',
                onTap: () async {
                  if (controller.contains(funnel.id)) {
                    await controller.remove(funnel.id);
                  } else {
                    await controller.addExisting(funnel.id);
                  }
                  if (context.mounted) Navigator.of(context).pop();
                },
              ),

            const SizedBox(height: AppTokens.s2),
            _ActionTile(
              icon: Icons.close,
              label: '닫기',
              color: AppColors.fg2,
              onTap: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmAndDelete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.bg1,
        title: Text('정말 삭제할까요?',
            style: AppTypography.h6(AppColors.fg)),
        content: Text(
          '"${funnel.name}" Funnel이 영구적으로 삭제됩니다.',
          style: AppTypography.body(AppColors.fg2),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('취소',
                style: AppTypography.body(AppColors.fg2)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('삭제',
                style: AppTypography.body(AppColors.danger)),
          ),
        ],
      ),
    );
    if (ok == true) {
      await controller.deleteCustom(funnel.id);
    }
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? AppColors.fg;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppTokens.s3),
        child: Row(
          children: [
            Icon(icon, color: tint, size: 22),
            const SizedBox(width: AppTokens.s3),
            Text(label, style: AppTypography.body(tint)),
          ],
        ),
      ),
    );
  }
}
