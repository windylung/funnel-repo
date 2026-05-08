// MyFunnelsController — 홈 ID 리스트 + 커스텀 Funnel 본체 캐시
//
// 책임:
//   1) ids: 홈 PageView 표시 순서
//   2) customFunnels: 사용자가 만든 Funnel 본체 (id ↔ Funnel)
//   3) resolve(id): catalog → custom 통합 조회 (HomeTab에서 단일 진입점)

import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/catalog/funnel_catalog.dart';
import '../data/models/funnel.dart';
import '../data/models/funnel_block.dart';
import '../data/my_funnels_repository.dart';

class MyFunnelsController extends ChangeNotifier {
  MyFunnelsController(this._repo);

  final MyFunnelsRepository _repo;

  List<String> _ids = [];
  Map<String, Funnel> _customMap = {};

  List<String> get ids => List.unmodifiable(_ids);
  List<Funnel> get customFunnels => List.unmodifiable(_customMap.values);

  // ── 초기화 ───────────────────────────────────────────────────

  Future<void> init() async {
    _ids = await _repo.loadIds();
    _customMap = await _repo.loadCustomFunnels();

    // resolve 불가능한 dangling id 정리
    final cleaned = _ids.where((id) => resolve(id) != null).toList();
    final didClean = cleaned.length != _ids.length;
    if (didClean) {
      _ids = cleaned;
      await _repo.saveIds(_ids);
    }

    notifyListeners();
  }

  // ── 통합 조회 ────────────────────────────────────────────────

  /// catalog 우선, 없으면 custom 캐시.
  Funnel? resolve(String id) {
    for (final f in FunnelCatalog.all) {
      if (f.id == id) return f;
    }
    return _customMap[id];
  }

  bool contains(String id) => _ids.contains(id);

  // ── 홈 리스트 조작 ───────────────────────────────────────────

  /// 카탈로그 또는 이미 존재하는 커스텀 Funnel을 홈에 추가.
  Future<void> addExisting(String id) async {
    if (_ids.contains(id)) return;
    if (resolve(id) == null) return;
    _ids = [..._ids, id];
    notifyListeners();
    await _repo.saveIds(_ids);
  }

  /// 호환용 alias (CatalogCard에서 컨트롤러.add 호출 중).
  Future<void> add(String id) => addExisting(id);

  Future<void> remove(String id) async {
    final wasInIds = _ids.contains(id);
    if (wasInIds) {
      _ids = _ids.where((e) => e != id).toList();
    }

    // 커스텀 Funnel은 ids에서 빠지면 본체도 함께 삭제 (홈 + 보관함이 같다는 정책)
    final isCustom = _customMap.containsKey(id);
    if (isCustom) {
      _customMap = Map.of(_customMap)..remove(id);
    }

    if (!wasInIds && !isCustom) return;

    notifyListeners();
    await Future.wait([
      if (wasInIds) _repo.saveIds(_ids),
      if (isCustom) _repo.saveCustomFunnels(_customMap),
    ]);
  }

  Future<void> reorder(int oldIndex, int newIndex) async {
    if (oldIndex < 0 || oldIndex >= _ids.length) return;
    final adjusted = newIndex > oldIndex ? newIndex - 1 : newIndex;
    final next = [..._ids];
    final moved = next.removeAt(oldIndex);
    next.insert(adjusted.clamp(0, next.length), moved);
    _ids = next;
    notifyListeners();
    await _repo.saveIds(_ids);
  }

  // ── Custom CRUD ──────────────────────────────────────────────

  /// 새 Funnel 생성 + 홈 리스트 끝에 자동 추가.
  Future<Funnel> createCustom({
    required String name,
    required String subtitle,
    required List<FunnelBlock> blocks,
  }) async {
    final id = _generateUniqueId();
    final now = DateTime.now().millisecondsSinceEpoch;
    final funnel = Funnel(
      id: id,
      name: name,
      subtitle: subtitle,
      blocks: blocks,
      source: FunnelSource.custom,
      createdAt: now,
      updatedAt: now,
    );

    _customMap = Map.of(_customMap)..[id] = funnel;
    _ids = [..._ids, id];

    notifyListeners();
    await Future.wait([
      _repo.saveCustomFunnels(_customMap),
      _repo.saveIds(_ids),
    ]);
    return funnel;
  }

  Future<void> updateCustom(Funnel funnel) async {
    if (!_customMap.containsKey(funnel.id)) return;
    final updated = funnel.copyWith(
      updatedAt: DateTime.now().millisecondsSinceEpoch,
    );
    _customMap = Map.of(_customMap)..[funnel.id] = updated;
    notifyListeners();
    await _repo.saveCustomFunnels(_customMap);
  }

  Future<void> deleteCustom(String id) async {
    if (!_customMap.containsKey(id)) return;
    _customMap = Map.of(_customMap)..remove(id);
    _ids = _ids.where((e) => e != id).toList();
    notifyListeners();
    await Future.wait([
      _repo.saveCustomFunnels(_customMap),
      _repo.saveIds(_ids),
    ]);
  }

  // ── 내부 ─────────────────────────────────────────────────────

  String _generateUniqueId() {
    final rand = Random();
    while (true) {
      final ts = DateTime.now().microsecondsSinceEpoch;
      final suffix = rand.nextInt(1 << 20).toRadixString(36);
      final id = 'custom_${ts.toRadixString(36)}_$suffix';
      if (!_customMap.containsKey(id) &&
          FunnelCatalog.all.every((f) => f.id != id)) {
        return id;
      }
    }
  }
}
