// FunnelEditorLauncher — 에디터를 push하고 결과를 알려주는 헬퍼.
// 어디서든 동일한 진입점을 사용하기 위해 단일 파일로 추출.

import 'package:flutter/material.dart';

import '../../data/models/funnel.dart';
import '../../state/my_funnels_controller.dart';
import 'funnel_editor_controller.dart';
import 'funnel_editor_page.dart';

/// 새 Funnel 작성. 저장되었으면 true 반환.
Future<bool> openFunnelCreator(
  BuildContext context, {
  required MyFunnelsController controller,
}) async {
  final editor = FunnelEditorController.create();
  final saved = await Navigator.of(context).push<bool>(
    MaterialPageRoute(
      builder: (_) => FunnelEditorPage(editor: editor, controller: controller),
    ),
  );
  editor.dispose();
  return saved == true;
}

/// 기존 custom Funnel 편집.
Future<bool> openFunnelEditor(
  BuildContext context, {
  required MyFunnelsController controller,
  required Funnel funnel,
}) async {
  final editor = FunnelEditorController.edit(funnel);
  final saved = await Navigator.of(context).push<bool>(
    MaterialPageRoute(
      builder: (_) => FunnelEditorPage(editor: editor, controller: controller),
    ),
  );
  editor.dispose();
  return saved == true;
}

/// 카탈로그 또는 다른 Funnel을 시작점으로 복제 → 편집.
Future<bool> openFunnelCloner(
  BuildContext context, {
  required MyFunnelsController controller,
  required Funnel source,
}) async {
  final editor = FunnelEditorController.clone(source);
  final saved = await Navigator.of(context).push<bool>(
    MaterialPageRoute(
      builder: (_) => FunnelEditorPage(editor: editor, controller: controller),
    ),
  );
  editor.dispose();
  return saved == true;
}
