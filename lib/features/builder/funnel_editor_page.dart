// FunnelEditorPage — Funnel 작성/편집 메인 화면 (Navigator.push)
//
// 모드는 FunnelEditorController에 의해 결정 (create/edit/clone).

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/funnel_block.dart';
import '../../state/my_funnels_controller.dart';
import '../home/widgets/platform_icon.dart';
import 'block_editor_sheet.dart';
import 'funnel_editor_controller.dart';
import 'funnel_validation.dart';
import 'widgets/editor_form_field.dart';

class FunnelEditorPage extends StatefulWidget {
  const FunnelEditorPage({
    super.key,
    required this.editor,
    required this.controller,
  });

  final FunnelEditorController editor;
  final MyFunnelsController controller;

  @override
  State<FunnelEditorPage> createState() => _FunnelEditorPageState();
}

class _FunnelEditorPageState extends State<FunnelEditorPage> {
  late final TextEditingController _name;
  late final TextEditingController _subtitle;

  String? _nameErr;
  String? _subtitleErr;
  String? _blocksErr;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.editor.name);
    _subtitle = TextEditingController(text: widget.editor.subtitle);
  }

  @override
  void dispose() {
    _name.dispose();
    _subtitle.dispose();
    super.dispose();
  }

  // ── 액션 ─────────────────────────────────────────────────────

  Future<bool> _confirmExitIfDirty() async {
    if (!widget.editor.isDirty) return true;
    final keep = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.bg1,
        title: Text('저장하지 않고 닫을까요?',
            style: AppTypography.h6(AppColors.fg)),
        content: Text(
          '변경사항이 사라집니다.',
          style: AppTypography.body(AppColors.fg2),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('계속 편집',
                style: AppTypography.body(AppColors.fg2)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('닫기',
                style: AppTypography.body(AppColors.danger)),
          ),
        ],
      ),
    );
    return keep ?? false;
  }

  Future<void> _onAddBlock() async {
    if (widget.editor.blocks.length >= FunnelValidation.blocksMax) return;
    final result = await showBlockEditorSheet(context);
    if (result == null) return;
    if (result.block != null) {
      widget.editor.addBlock(result.block!);
    }
  }

  Future<void> _onEditBlock(int index) async {
    final result = await showBlockEditorSheet(
      context,
      initial: widget.editor.blocks[index],
    );
    if (result == null) return;
    if (result.isDelete) {
      widget.editor.removeBlock(index);
      return;
    }
    if (result.block != null) {
      widget.editor.updateBlock(index, result.block!);
    }
  }

  Future<void> _onSave() async {
    setState(() {
      _nameErr = FunnelValidation.funnelName(widget.editor.name);
      _subtitleErr = FunnelValidation.funnelSubtitle(widget.editor.subtitle);
      _blocksErr = FunnelValidation.blocksList(widget.editor.blocks);
    });
    final err = widget.editor.validate();
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(err),
          backgroundColor: AppColors.bg1,
        ),
      );
      return;
    }

    if (widget.editor.mode == EditorMode.edit &&
        widget.editor.editingId != null) {
      final existing = widget.controller.resolve(widget.editor.editingId!);
      if (existing != null) {
        await widget.controller.updateCustom(
          existing.copyWith(
            name: widget.editor.name.trim(),
            subtitle: widget.editor.subtitle.trim(),
            blocks: widget.editor.blocks,
          ),
        );
      }
    } else {
      await widget.controller.createCustom(
        name: widget.editor.name.trim(),
        subtitle: widget.editor.subtitle.trim(),
        blocks: widget.editor.blocks,
      );
    }

    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  // ── UI ──────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ));

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _confirmExitIfDirty() && mounted) {
          Navigator.of(context).pop();
        }
      },
      child: ListenableBuilder(
        listenable: widget.editor,
        builder: (context, _) {
          final blocks = widget.editor.blocks;
          return Scaffold(
            backgroundColor: AppColors.bg,
            appBar: _EditorAppBar(
              title: widget.editor.pageTitle,
              onClose: () async {
                if (await _confirmExitIfDirty() && mounted) {
                  Navigator.of(context).pop();
                }
              },
            ),
            body: SafeArea(
              top: false,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppTokens.pagePadding,
                  AppTokens.s4,
                  AppTokens.pagePadding,
                  AppTokens.s5,
                ),
                children: [
                  // ── 메타 ──
                  EditorFormField(
                    label: '이름',
                    controller: _name,
                    hint: '예: Sunday Reset',
                    maxLength: FunnelValidation.nameMax,
                    errorText: _nameErr,
                    onChanged: (v) {
                      widget.editor.setName(v);
                      if (_nameErr != null) {
                        setState(() => _nameErr =
                            FunnelValidation.funnelName(v));
                      }
                    },
                  ),
                  const SizedBox(height: AppTokens.s3),

                  EditorFormField(
                    label: '부제',
                    controller: _subtitle,
                    hint: '예: Coffee · Reading · Walk',
                    maxLength: FunnelValidation.subtitleMax,
                    errorText: _subtitleErr,
                    onChanged: (v) {
                      widget.editor.setSubtitle(v);
                      if (_subtitleErr != null) {
                        setState(() => _subtitleErr =
                            FunnelValidation.funnelSubtitle(v));
                      }
                    },
                  ),

                  const SizedBox(height: AppTokens.s5),

                  // ── 블록 헤더 ──
                  Row(
                    children: [
                      Text(
                        '블록 (${blocks.length}/${FunnelValidation.blocksMax})',
                        style: AppTypography.eyebrow(AppColors.fg2),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed:
                            blocks.length >= FunnelValidation.blocksMax
                                ? null
                                : _onAddBlock,
                        child: Text(
                          '+ 블록 추가',
                          style: AppTypography.bodySm(
                            blocks.length >= FunnelValidation.blocksMax
                                ? AppColors.fg3
                                : AppColors.accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_blocksErr != null) ...[
                    const SizedBox(height: AppTokens.s1),
                    Text(_blocksErr!,
                        style: AppTypography.caption(AppColors.danger)),
                  ],
                  const SizedBox(height: AppTokens.s2),

                  // ── 블록 리스트 (ReorderableListView) ──
                  if (blocks.isEmpty)
                    _EmptyBlocksHint(onTap: _onAddBlock)
                  else
                    ReorderableListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      buildDefaultDragHandles: false,
                      itemCount: blocks.length,
                      onReorder: widget.editor.reorderBlocks,
                      itemBuilder: (ctx, index) {
                        final block = blocks[index];
                        return _BlockTile(
                          key: ValueKey('block_$index-${block.title}'),
                          index: index,
                          block: block,
                          onTap: () => _onEditBlock(index),
                        );
                      },
                    ),
                ],
              ),
            ),
            bottomNavigationBar: _BottomActionBar(
              onCancel: () async {
                if (await _confirmExitIfDirty() && mounted) {
                  Navigator.of(context).pop();
                }
              },
              onSave: _onSave,
              canSave: widget.editor.canSave,
            ),
          );
        },
      ),
    );
  }
}

// ── 컴포넌트 ────────────────────────────────────────────────────

class _EditorAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _EditorAppBar({required this.title, required this.onClose});

  final String title;
  final VoidCallback onClose;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.bg,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.close, color: AppColors.fg, size: 22),
        onPressed: onClose,
      ),
      title: Text(title, style: AppTypography.h6(AppColors.fg)),
      centerTitle: true,
    );
  }
}

class _EmptyBlocksHint extends StatelessWidget {
  const _EmptyBlocksHint({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppTokens.s6,
          horizontal: AppTokens.s5,
        ),
        decoration: BoxDecoration(
          color: AppColors.fgA04,
          borderRadius: AppTokens.brLg,
          border: Border.all(color: AppColors.fgA12, width: 1),
        ),
        child: Column(
          children: [
            const Icon(
              Icons.add_circle_outline,
              color: AppColors.accent,
              size: 32,
            ),
            const SizedBox(height: AppTokens.s2),
            Text(
              '첫 블록을 추가해 보세요',
              style: AppTypography.body(AppColors.fg),
            ),
            const SizedBox(height: AppTokens.s1),
            Text(
              '음악, 영상, 도서 등 원하는 플랫폼을 카드로 묶을 수 있어요.',
              style: AppTypography.caption(AppColors.fg2),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _BlockTile extends StatelessWidget {
  const _BlockTile({
    super.key,
    required this.index,
    required this.block,
    required this.onTap,
  });

  final int index;
  final FunnelBlock block;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTokens.s2),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppTokens.s3),
          decoration: BoxDecoration(
            color: AppColors.fgA04,
            borderRadius: AppTokens.brMd,
            border: Border.all(color: AppColors.fgA08, width: 1),
          ),
          child: Row(
            children: [
              // 드래그 핸들
              ReorderableDragStartListener(
                index: index,
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    Icons.drag_indicator,
                    color: AppColors.fg3,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: AppTokens.s2),

              // 아이콘
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.btnSecondary,
                  borderRadius: AppTokens.brSm,
                ),
                child: Center(
                  child: PlatformIcon(type: block.type, size: 20),
                ),
              ),
              const SizedBox(width: AppTokens.s3),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      block.platform.isEmpty ? '플랫폼 미입력' : block.platform,
                      style: AppTypography.eyebrow(AppColors.fg2),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      block.title.isEmpty ? '제목 미입력' : block.title,
                      style: AppTypography.body(AppColors.fg),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right,
                  color: AppColors.fg3, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomActionBar extends StatelessWidget {
  const _BottomActionBar({
    required this.onCancel,
    required this.onSave,
    required this.canSave,
  });

  final VoidCallback onCancel;
  final VoidCallback onSave;
  final bool canSave;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.bg1,
        border: Border(
          top: BorderSide(color: AppColors.fgA08, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppTokens.pagePadding,
            AppTokens.s3,
            AppTokens.pagePadding,
            AppTokens.s3,
          ),
          child: Row(
            children: [
              TextButton(
                onPressed: onCancel,
                child:
                    Text('취소', style: AppTypography.body(AppColors.fg2)),
              ),
              const Spacer(),
              GestureDetector(
                onTap: canSave ? onSave : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTokens.s6,
                    vertical: AppTokens.s3,
                  ),
                  decoration: BoxDecoration(
                    color: canSave ? AppColors.accent : AppColors.fgA12,
                    borderRadius: AppTokens.brPill,
                  ),
                  child: Text(
                    '저장',
                    style: AppTypography.body(
                      canSave ? AppColors.paper : AppColors.fg3,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
