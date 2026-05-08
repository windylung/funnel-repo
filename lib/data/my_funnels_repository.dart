// MyFunnelsRepository — SharedPreferences 기반 영속화
//
// 키 구조:
//   my_funnel_ids       : List<String>     — 홈 표시 순서대로 보장된 ID 배열
//   custom_funnels_v1   : String (JSON)    — { "<id>": <FunnelJson>, ... }
//
// v1 suffix는 향후 마이그레이션을 위한 버전 키.

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'models/funnel.dart';

class MyFunnelsRepository {
  static const _idsKey = 'my_funnel_ids';
  static const _customKey = 'custom_funnels_v1';

  Future<List<String>> loadIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_idsKey) ?? [];
  }

  Future<void> saveIds(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_idsKey, ids);
  }

  /// 사용자가 생성한 Funnel 본체 로드.
  /// 파싱 실패 항목은 조용히 스킵하여 앱 무중단 보장.
  Future<Map<String, Funnel>> loadCustomFunnels() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_customKey);
    if (raw == null || raw.isEmpty) return {};

    final Map<String, Funnel> result = {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return {};
      decoded.forEach((key, value) {
        if (key is! String || value is! Map) return;
        try {
          final funnel = Funnel.fromJson(value.cast<String, dynamic>());
          result[key] = funnel;
        } on FormatException {
          // 깨진 항목 스킵
        }
      });
    } on FormatException {
      return {};
    }
    return result;
  }

  Future<void> saveCustomFunnels(Map<String, Funnel> funnels) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      funnels.map((id, f) => MapEntry(id, f.toJson())),
    );
    await prefs.setString(_customKey, encoded);
  }
}
