// FunnelCatalog — admin/유저가 등록한 모든 Funnel의 정적 목록
// 새 Funnel 추가 시 funnels/ 폴더에 파일 추가 후 all 리스트에 등록.

import '../models/funnel.dart';
import 'funnels/rm_funnel.dart';
import 'funnels/runner_funnel.dart';

abstract final class FunnelCatalog {
  static const List<Funnel> all = [
    rmFunnel,
    runnerFunnel,
  ];
}
