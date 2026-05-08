// FunnelEditorController — 에디터 페이지 한정 임시 상태
//
// 모드: new (신규) / edit (기존 수정) / clone (카탈로그 복제)
//   * edit:  baseId 유지 → 저장 시 updateCustom
//   * new/clone: baseId 없음 → 저장 시 createCustom

import 'package:flutter/foundation.dart';

import '../../data/models/funnel.dart';
import '../../data/models/funnel_block.dart';
import 'funnel_validation.dart';

enum EditorMode { create, edit, clone }

class FunnelEditorController extends ChangeNotifier {
  FunnelEditorController.create()
      : _mode = EditorMode.create,
        _editingId = null,
        _name = '',
        _subtitle = '',
        _blocks = const [];

  FunnelEditorController.edit(Funnel funnel)
      : _mode = EditorMode.edit,
        _editingId = funnel.id,
        _name = funnel.name,
        _subtitle = funnel.subtitle,
        _blocks = List.of(funnel.blocks);

  /// 카탈로그 또는 다른 사용자 Funnel을 시작점으로 복제.
  /// 저장 시 새 ID로 createCustom 호출.
  FunnelEditorController.clone(Funnel funnel)
      : _mode = EditorMode.clone,
        _editingId = null,
        _name = '${funnel.name} 복사본',
        _subtitle = funnel.subtitle,
        _blocks = List.of(funnel.blocks);

  final EditorMode _mode;
  final String? _editingId;

  String _name;
  String _subtitle;
  List<FunnelBlock> _blocks;

  bool _dirty = false;

  // ── getters ──────────────────────────────────────────────────

  EditorMode get mode => _mode;
  String? get editingId => _editingId;
  String get name => _name;
  String get subtitle => _subtitle;
  List<FunnelBlock> get blocks => List.unmodifiable(_blocks);
  bool get isDirty => _dirty;

  String get pageTitle => switch (_mode) {
        EditorMode.create => '새 Funnel',
        EditorMode.edit => 'Funnel 편집',
        EditorMode.clone => '복제 후 편집',
      };

  /// 저장 가능 여부 — UI 버튼 활성화에 사용
  bool get canSave => validate() == null;

  // ── setters ──────────────────────────────────────────────────

  void setName(String value) {
    if (_name == value) return;
    _name = value;
    _dirty = true;
    notifyListeners();
  }

  void setSubtitle(String value) {
    if (_subtitle == value) return;
    _subtitle = value;
    _dirty = true;
    notifyListeners();
  }

  void addBlock(FunnelBlock block) {
    if (_blocks.length >= FunnelValidation.blocksMax) return;
    _blocks = [..._blocks, block];
    _dirty = true;
    notifyListeners();
  }

  void updateBlock(int index, FunnelBlock block) {
    if (index < 0 || index >= _blocks.length) return;
    final next = [..._blocks];
    next[index] = block;
    _blocks = next;
    _dirty = true;
    notifyListeners();
  }

  void removeBlock(int index) {
    if (index < 0 || index >= _blocks.length) return;
    final next = [..._blocks]..removeAt(index);
    _blocks = next;
    _dirty = true;
    notifyListeners();
  }

  void reorderBlocks(int oldIndex, int newIndex) {
    if (oldIndex < 0 || oldIndex >= _blocks.length) return;
    final adjusted = newIndex > oldIndex ? newIndex - 1 : newIndex;
    final next = [..._blocks];
    final moved = next.removeAt(oldIndex);
    next.insert(adjusted.clamp(0, next.length), moved);
    _blocks = next;
    _dirty = true;
    notifyListeners();
  }

  // ── 검증 ─────────────────────────────────────────────────────

  /// 전체 검증 — 첫 번째 에러 메시지 반환, 정상이면 null.
  String? validate() {
    final nameErr = FunnelValidation.funnelName(_name);
    if (nameErr != null) return nameErr;

    final subtitleErr = FunnelValidation.funnelSubtitle(_subtitle);
    if (subtitleErr != null) return subtitleErr;

    final blocksErr = FunnelValidation.blocksList(_blocks);
    if (blocksErr != null) return blocksErr;

    return null;
  }
}
