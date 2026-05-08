// ItemEditorSheet — BlockItem 1개 추가/편집 (modalBottomSheet)
//
// 반환값: 저장 → BlockItem, 취소/dismiss → null
// 삭제 버튼(편집 모드에서만 노출)을 누르면 _ItemSheetResult.delete 반환.

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/block_item.dart';
import 'funnel_validation.dart';
import 'widgets/editor_form_field.dart';

class ItemSheetResult {
  const ItemSheetResult.save(this.item) : isDelete = false;
  const ItemSheetResult.delete()
      : item = null,
        isDelete = true;

  final BlockItem? item;
  final bool isDelete;
}

Future<ItemSheetResult?> showItemEditorSheet(
  BuildContext context, {
  BlockItem? initial,
}) {
  return showModalBottomSheet<ItemSheetResult>(
    context: context,
    backgroundColor: AppColors.bg1,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppTokens.rXl)),
    ),
    builder: (_) => _ItemEditorSheet(initial: initial),
  );
}

class _ItemEditorSheet extends StatefulWidget {
  const _ItemEditorSheet({this.initial});

  final BlockItem? initial;

  @override
  State<_ItemEditorSheet> createState() => _ItemEditorSheetState();
}

class _ItemEditorSheetState extends State<_ItemEditorSheet> {
  late final TextEditingController _title;
  late final TextEditingController _subtitle;
  late final TextEditingController _url;

  String? _titleErr;
  String? _subtitleErr;
  String? _urlErr;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.initial?.title ?? '');
    _subtitle = TextEditingController(text: widget.initial?.subtitle ?? '');
    _url = TextEditingController(text: widget.initial?.url ?? '');
  }

  @override
  void dispose() {
    _title.dispose();
    _subtitle.dispose();
    _url.dispose();
    super.dispose();
  }

  void _onSave() {
    final t = FunnelValidation.itemTitle(_title.text);
    final s = FunnelValidation.itemSubtitle(_subtitle.text);
    final u = FunnelValidation.url(_url.text, allowEmpty: true);

    setState(() {
      _titleErr = t;
      _subtitleErr = s;
      _urlErr = u;
    });

    if (t != null || s != null || u != null) return;

    final item = BlockItem(
      title: _title.text.trim(),
      subtitle: _subtitle.text.trim(),
      url: _url.text.trim().isEmpty ? null : _url.text.trim(),
    );
    Navigator.of(context).pop(ItemSheetResult.save(item));
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;

    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppTokens.pagePadding,
            AppTokens.s4,
            AppTokens.pagePadding,
            AppTokens.s5,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // 핸들 + 제목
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
              Text(
                _isEdit ? '아이템 편집' : '아이템 추가',
                style: AppTypography.h6(AppColors.fg),
              ),
              const SizedBox(height: AppTokens.s4),

              EditorFormField(
                label: '제목',
                controller: _title,
                hint: '예: So What',
                maxLength: FunnelValidation.itemTitleMax,
                errorText: _titleErr,
                autofocus: !_isEdit,
              ),
              const SizedBox(height: AppTokens.s3),

              EditorFormField(
                label: '부제목',
                controller: _subtitle,
                hint: '예: Miles Davis',
                maxLength: FunnelValidation.itemSubtitleMax,
                errorText: _subtitleErr,
              ),
              const SizedBox(height: AppTokens.s3),

              EditorFormField(
                label: '링크 (선택)',
                controller: _url,
                hint: 'https://...',
                keyboardType: TextInputType.url,
                errorText: _urlErr,
              ),

              const SizedBox(height: AppTokens.s5),

              // 버튼 행
              Row(
                children: [
                  if (_isEdit)
                    TextButton(
                      onPressed: () => Navigator.of(context)
                          .pop(const ItemSheetResult.delete()),
                      child: Text(
                        '삭제',
                        style: AppTypography.body(AppColors.danger),
                      ),
                    ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      '취소',
                      style: AppTypography.body(AppColors.fg2),
                    ),
                  ),
                  const SizedBox(width: AppTokens.s2),
                  GestureDetector(
                    onTap: _onSave,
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
            ],
          ),
        ),
      ),
    );
  }
}
