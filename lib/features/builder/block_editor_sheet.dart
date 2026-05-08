// BlockEditorSheet — FunnelBlock 1개 추가/편집 (modalBottomSheet 90%)
//
// 반환값: 저장 → BlockSheetResult.save(block), 삭제 → BlockSheetResult.delete,
//         취소/dismiss → null

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/block_item.dart';
import '../../data/models/funnel_block.dart';
import '../home/widgets/platform_icon.dart';
import 'funnel_validation.dart';
import 'item_editor_sheet.dart';
import 'widgets/editor_form_field.dart';

class BlockSheetResult {
  const BlockSheetResult.save(this.block) : isDelete = false;
  const BlockSheetResult.delete()
      : block = null,
        isDelete = true;

  final FunnelBlock? block;
  final bool isDelete;
}

/// 블록 타입 카탈로그 — PlatformIcon이 지원하는 키와 라벨을 매핑.
const _blockTypeOptions = <_BlockTypeOption>[
  _BlockTypeOption(key: 'music', label: '음악'),
  _BlockTypeOption(key: 'video', label: '영상'),
  _BlockTypeOption(key: 'books', label: '도서'),
  _BlockTypeOption(key: 'strava', label: '러닝'),
  _BlockTypeOption(key: 'podcast', label: '팟캐스트'),
  _BlockTypeOption(key: 'apple_podcast', label: 'Apple Pod.'),
  _BlockTypeOption(key: 'racecheck', label: '대회'),
  _BlockTypeOption(key: 'marathon', label: '마라톤'),
];

class _BlockTypeOption {
  const _BlockTypeOption({required this.key, required this.label});
  final String key;
  final String label;
}

Future<BlockSheetResult?> showBlockEditorSheet(
  BuildContext context, {
  FunnelBlock? initial,
}) {
  return showModalBottomSheet<BlockSheetResult>(
    context: context,
    backgroundColor: AppColors.bg1,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppTokens.rXl)),
    ),
    builder: (_) => _BlockEditorSheet(initial: initial),
  );
}

class _BlockEditorSheet extends StatefulWidget {
  const _BlockEditorSheet({this.initial});

  final FunnelBlock? initial;

  @override
  State<_BlockEditorSheet> createState() => _BlockEditorSheetState();
}

class _BlockEditorSheetState extends State<_BlockEditorSheet> {
  late String _type;
  late final TextEditingController _platform;
  late final TextEditingController _title;
  late final TextEditingController _description;
  late final TextEditingController _url;
  late final TextEditingController _tagInput;

  late List<BlockItem> _items;
  late List<String> _tags;

  String? _platformErr;
  String? _titleErr;
  String? _descErr;
  String? _urlErr;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final init = widget.initial;
    _type = init?.type ?? _blockTypeOptions.first.key;
    _platform = TextEditingController(text: init?.platform ?? '');
    _title = TextEditingController(text: init?.title ?? '');
    _description = TextEditingController(text: init?.description ?? '');
    _url = TextEditingController(text: init?.url ?? '');
    _tagInput = TextEditingController();
    _items = List.of(init?.items ?? const []);
    _tags = List.of(init?.tags ?? const []);
  }

  @override
  void dispose() {
    _platform.dispose();
    _title.dispose();
    _description.dispose();
    _url.dispose();
    _tagInput.dispose();
    super.dispose();
  }

  // ── 아이템 핸들러 ───────────────────────────────────────────

  Future<void> _addItem() async {
    if (_items.length >= FunnelValidation.itemsMax) return;
    final result = await showItemEditorSheet(context);
    if (result == null) return;
    if (result.item != null) {
      setState(() => _items = [..._items, result.item!]);
    }
  }

  Future<void> _editItem(int index) async {
    final result =
        await showItemEditorSheet(context, initial: _items[index]);
    if (result == null) return;
    if (result.isDelete) {
      setState(() => _items = [..._items]..removeAt(index));
      return;
    }
    if (result.item != null) {
      final next = [..._items];
      next[index] = result.item!;
      setState(() => _items = next);
    }
  }

  // ── 태그 핸들러 ─────────────────────────────────────────────

  void _addTag(String raw) {
    final tag = raw.trim().replaceAll(',', '');
    if (tag.isEmpty) return;
    if (_tags.length >= FunnelValidation.tagsMax) return;
    if (FunnelValidation.tag(tag) != null) return;
    if (_tags.contains(tag)) {
      _tagInput.clear();
      return;
    }
    setState(() {
      _tags = [..._tags, tag];
      _tagInput.clear();
    });
  }

  void _removeTag(String tag) {
    setState(() => _tags = _tags.where((t) => t != tag).toList());
  }

  // ── 저장 ────────────────────────────────────────────────────

  void _onSave() {
    final p = FunnelValidation.platform(_platform.text);
    final t = FunnelValidation.blockTitle(_title.text);
    final d = FunnelValidation.blockDescription(_description.text);
    final u = FunnelValidation.url(_url.text);

    setState(() {
      _platformErr = p;
      _titleErr = t;
      _descErr = d;
      _urlErr = u;
    });

    if (p != null || t != null || d != null || u != null) return;

    final block = FunnelBlock(
      type: _type,
      platform: _platform.text.trim(),
      title: _title.text.trim(),
      description: _description.text.trim(),
      url: _url.text.trim(),
      items: _items,
      tags: _tags,
    );
    Navigator.of(context).pop(BlockSheetResult.save(block));
  }

  // ── UI ──────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;
    final mediaHeight = MediaQuery.of(context).size.height;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: mediaHeight * 0.92),
      child: Padding(
        padding: EdgeInsets.only(bottom: viewInsets.bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── 헤더 ──
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTokens.pagePadding,
                AppTokens.s3,
                AppTokens.pagePadding,
                AppTokens.s2,
              ),
              child: Column(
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
                  const SizedBox(height: AppTokens.s3),
                  Row(
                    children: [
                      Text(
                        _isEdit ? '블록 편집' : '블록 추가',
                        style: AppTypography.h6(AppColors.fg),
                      ),
                      const Spacer(),
                      if (_isEdit)
                        TextButton(
                          onPressed: () => Navigator.of(context)
                              .pop(const BlockSheetResult.delete()),
                          child: Text(
                            '삭제',
                            style: AppTypography.body(AppColors.danger),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            // ── 본문 (스크롤) ──
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppTokens.pagePadding,
                  AppTokens.s2,
                  AppTokens.pagePadding,
                  AppTokens.s4,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('타입',
                        style: AppTypography.eyebrow(AppColors.fg2)),
                    const SizedBox(height: AppTokens.s2),
                    _TypeGrid(
                      selected: _type,
                      onSelect: (k) => setState(() => _type = k),
                    ),
                    const SizedBox(height: AppTokens.s4),

                    EditorFormField(
                      label: '플랫폼',
                      controller: _platform,
                      hint: '예: Spotify',
                      maxLength: FunnelValidation.platformMax,
                      errorText: _platformErr,
                    ),
                    const SizedBox(height: AppTokens.s3),

                    EditorFormField(
                      label: '제목',
                      controller: _title,
                      hint: '예: Jazz / R&B Playlist',
                      maxLength: FunnelValidation.blockTitleMax,
                      errorText: _titleErr,
                    ),
                    const SizedBox(height: AppTokens.s3),

                    EditorFormField(
                      label: '설명',
                      controller: _description,
                      hint: '한 줄 설명',
                      maxLength: FunnelValidation.blockDescMax,
                      errorText: _descErr,
                    ),
                    const SizedBox(height: AppTokens.s3),

                    EditorFormField(
                      label: '대표 링크',
                      controller: _url,
                      hint: 'https://...',
                      keyboardType: TextInputType.url,
                      errorText: _urlErr,
                    ),
                    const SizedBox(height: AppTokens.s4),

                    // ── 태그 ──
                    Text('태그 (${_tags.length}/${FunnelValidation.tagsMax})',
                        style: AppTypography.eyebrow(AppColors.fg2)),
                    const SizedBox(height: AppTokens.s2),
                    _TagInputRow(
                      controller: _tagInput,
                      onSubmit: _addTag,
                      enabled: _tags.length < FunnelValidation.tagsMax,
                    ),
                    if (_tags.isNotEmpty) ...[
                      const SizedBox(height: AppTokens.s2),
                      Wrap(
                        spacing: AppTokens.s2,
                        runSpacing: AppTokens.s2,
                        children: _tags
                            .map((t) => _TagChip(
                                  label: t,
                                  onRemove: () => _removeTag(t),
                                ))
                            .toList(),
                      ),
                    ],

                    const SizedBox(height: AppTokens.s5),

                    // ── 아이템 헤더 ──
                    Row(
                      children: [
                        Text(
                          '아이템 (${_items.length}/${FunnelValidation.itemsMax})',
                          style: AppTypography.eyebrow(AppColors.fg2),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: _items.length >= FunnelValidation.itemsMax
                              ? null
                              : _addItem,
                          child: Text(
                            '+ 아이템 추가',
                            style: AppTypography.bodySm(
                              _items.length >= FunnelValidation.itemsMax
                                  ? AppColors.fg3
                                  : AppColors.accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTokens.s2),

                    if (_items.isEmpty)
                      Container(
                        padding:
                            const EdgeInsets.all(AppTokens.cardPadding),
                        decoration: BoxDecoration(
                          color: AppColors.fgA04,
                          borderRadius: AppTokens.brMd,
                          border: Border.all(
                            color: AppColors.fgA12,
                            width: 1,
                          ),
                        ),
                        child: Text(
                          '아직 추가된 아이템이 없습니다.',
                          style: AppTypography.bodySm(AppColors.fg3),
                        ),
                      )
                    else
                      Column(
                        children: List.generate(_items.length, (i) {
                          final item = _items[i];
                          return _ItemRow(
                            title: item.title,
                            subtitle: item.subtitle,
                            onTap: () => _editItem(i),
                          );
                        }),
                      ),
                  ],
                ),
              ),
            ),

            // ── 하단 액션 바 ──
            _BottomBar(onCancel: () => Navigator.of(context).pop(), onSave: _onSave),
          ],
        ),
      ),
    );
  }
}

// ── 하위 위젯 ───────────────────────────────────────────────────

class _TypeGrid extends StatelessWidget {
  const _TypeGrid({required this.selected, required this.onSelect});

  final String selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppTokens.s2,
      runSpacing: AppTokens.s2,
      children: _blockTypeOptions.map((opt) {
        final isSelected = selected == opt.key;
        return GestureDetector(
          onTap: () => onSelect(opt.key),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(
              horizontal: AppTokens.s3,
              vertical: AppTokens.s2,
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.emberA20 : AppColors.fgA08,
              borderRadius: AppTokens.brPill,
              border: Border.all(
                color: isSelected ? AppColors.accent : AppColors.fgA12,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PlatformIcon(type: opt.key, size: 18),
                const SizedBox(width: AppTokens.s2),
                Text(
                  opt.label,
                  style: AppTypography.bodySm(
                    isSelected ? AppColors.fg : AppColors.fg2,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _TagInputRow extends StatelessWidget {
  const _TagInputRow({
    required this.controller,
    required this.onSubmit,
    required this.enabled,
  });

  final TextEditingController controller;
  final ValueChanged<String> onSubmit;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.fgA08,
              borderRadius: AppTokens.brMd,
              border: Border.all(color: AppColors.fgA12, width: 1),
            ),
            child: TextField(
              controller: controller,
              enabled: enabled,
              onSubmitted: onSubmit,
              textInputAction: TextInputAction.done,
              style: AppTypography.body(AppColors.fg),
              cursorColor: AppColors.accent,
              decoration: InputDecoration(
                hintText: enabled ? '태그 입력 후 엔터' : '최대 개수 도달',
                hintStyle: AppTypography.body(AppColors.fg3),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppTokens.s4,
                  vertical: AppTokens.s3,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppTokens.s2),
        TextButton(
          onPressed: enabled ? () => onSubmit(controller.text) : null,
          child: Text(
            '추가',
            style: AppTypography.body(
              enabled ? AppColors.accent : AppColors.fg3,
            ),
          ),
        ),
      ],
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({required this.label, required this.onRemove});

  final String label;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onRemove,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTokens.s3,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: AppColors.emberA20,
          borderRadius: AppTokens.brPill,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('#$label', style: AppTypography.bodySm(AppColors.accent)),
            const SizedBox(width: AppTokens.s1),
            const Icon(Icons.close, color: AppColors.accent, size: 14),
          ],
        ),
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppTokens.s2),
        padding: const EdgeInsets.symmetric(
          horizontal: AppTokens.s4,
          vertical: AppTokens.s3,
        ),
        decoration: BoxDecoration(
          color: AppColors.fgA04,
          borderRadius: AppTokens.brMd,
          border: Border.all(color: AppColors.fgA08, width: 1),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.body(AppColors.fg),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitle.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: AppTypography.caption(AppColors.fg3),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.fg3, size: 20),
          ],
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.onCancel, required this.onSave});

  final VoidCallback onCancel;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTokens.pagePadding,
        vertical: AppTokens.s3,
      ),
      decoration: const BoxDecoration(
        color: AppColors.bg1,
        border: Border(
          top: BorderSide(color: AppColors.fgA08, width: 1),
        ),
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
            onTap: onSave,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTokens.s5,
                vertical: AppTokens.s3,
              ),
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: AppTokens.brPill,
              ),
              child: Text(
                '완료',
                style: AppTypography.body(AppColors.paper),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
