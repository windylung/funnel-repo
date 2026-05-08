// SearchTab — 카탈로그 + 내 Funnel 통합 관리 화면 (Navigator.push)
//
// 상단: 뒤로가기 + 제목 + + 새 Funnel 버튼
// 본문: 검색창 → 세그먼트 토글(둘러보기 / 내 Funnel) → 필터링된 카드 리스트

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/theme/app_typography.dart';
import '../../data/catalog/funnel_catalog.dart';
import '../../data/models/funnel.dart';
import '../../state/my_funnels_controller.dart';
import '../builder/funnel_action_sheet.dart';
import '../builder/funnel_editor_launcher.dart';
import 'widgets/catalog_card.dart';

enum _SearchSegment { browse, mine }

class SearchTab extends StatefulWidget {
  const SearchTab({super.key, required this.controller});

  final MyFunnelsController controller;

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  final _searchController = TextEditingController();
  String _query = '';
  _SearchSegment _segment = _SearchSegment.browse;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ── 데이터 분기 ────────────────────────────────────────────

  List<Funnel> _baseFor(_SearchSegment s) => switch (s) {
        _SearchSegment.browse => FunnelCatalog.all,
        _SearchSegment.mine => widget.controller.customFunnels,
      };

  List<Funnel> _filter(List<Funnel> source) {
    if (_query.isEmpty) return source;
    final q = _query.toLowerCase();
    return source.where((f) => _matches(f, q)).toList();
  }

  bool _matches(Funnel funnel, String q) {
    if (funnel.name.toLowerCase().contains(q)) return true;
    if (funnel.subtitle.toLowerCase().contains(q)) return true;
    for (final block in funnel.blocks) {
      if (block.platform.toLowerCase().contains(q)) return true;
      if (block.tags.any((tag) => tag.toLowerCase().contains(q))) return true;
    }
    return false;
  }

  // ── UI ──────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ));

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: widget.controller,
          builder: (context, _) {
            final funnels = _filter(_baseFor(_segment));

            return Column(
              children: [
                _Header(
                  onBack: () => Navigator.of(context).pop(),
                  onCreate: () async {
                    final saved = await openFunnelCreator(
                      context,
                      controller: widget.controller,
                    );
                    if (saved && mounted) {
                      setState(() => _segment = _SearchSegment.mine);
                    }
                  },
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppTokens.pagePadding,
                    AppTokens.s3,
                    AppTokens.pagePadding,
                    AppTokens.s2,
                  ),
                  child: _SearchField(
                    controller: _searchController,
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTokens.pagePadding,
                  ),
                  child: _SegmentToggle(
                    segment: _segment,
                    myCount: widget.controller.customFunnels.length,
                    catalogCount: FunnelCatalog.all.length,
                    onChanged: (s) => setState(() => _segment = s),
                  ),
                ),
                const SizedBox(height: AppTokens.s2),
                Expanded(
                  child: funnels.isEmpty
                      ? _EmptyState(
                          segment: _segment,
                          query: _query,
                          onCreate: () async {
                            final saved = await openFunnelCreator(
                              context,
                              controller: widget.controller,
                            );
                            if (saved && mounted) {
                              setState(
                                  () => _segment = _SearchSegment.mine);
                            }
                          },
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppTokens.pagePadding,
                            vertical: AppTokens.s2,
                          ),
                          itemCount: funnels.length,
                          itemBuilder: (context, i) {
                            final f = funnels[i];
                            return CatalogCard(
                              funnel: f,
                              controller: widget.controller,
                              showAddButton:
                                  _segment == _SearchSegment.browse,
                              onMore: () => showFunnelActionSheet(
                                context,
                                funnel: f,
                                controller: widget.controller,
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ── Header ──────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  const _Header({required this.onBack, required this.onCreate});

  final VoidCallback onBack;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppTokens.s2,
        AppTokens.s3,
        AppTokens.s3,
        0,
      ),
      child: Row(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onBack,
            child: const SizedBox(
              width: 40,
              height: 40,
              child: Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.fg2,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: AppTokens.s2),
          Text('Funnel 둘러보기', style: AppTypography.h5(AppColors.fg)),
          const Spacer(),
          GestureDetector(
            onTap: onCreate,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTokens.s3,
                vertical: AppTokens.s2,
              ),
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: AppTokens.brPill,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.add, color: AppColors.paper, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    '새 Funnel',
                    style: AppTypography.bodySm(AppColors.paper),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Search field ────────────────────────────────────────────────

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.fgA08,
        borderRadius: AppTokens.brMd,
        border: Border.all(color: AppColors.fgA12, width: 1),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppTypography.body(AppColors.fg),
        cursorColor: AppColors.accent,
        decoration: InputDecoration(
          hintText: '이름, 태그, 플랫폼으로 검색',
          hintStyle: AppTypography.body(AppColors.fg3),
          prefixIcon:
              const Icon(Icons.search, color: AppColors.fg3, size: 20),
          suffixIcon: controller.text.isNotEmpty
              ? GestureDetector(
                  onTap: () {
                    controller.clear();
                    onChanged('');
                  },
                  child: const Icon(
                    Icons.close,
                    color: AppColors.fg3,
                    size: 18,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppTokens.s4,
            vertical: AppTokens.s3,
          ),
        ),
      ),
    );
  }
}

// ── Segment toggle ──────────────────────────────────────────────

class _SegmentToggle extends StatelessWidget {
  const _SegmentToggle({
    required this.segment,
    required this.myCount,
    required this.catalogCount,
    required this.onChanged,
  });

  final _SearchSegment segment;
  final int myCount;
  final int catalogCount;
  final ValueChanged<_SearchSegment> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.fgA04,
        borderRadius: AppTokens.brPill,
        border: Border.all(color: AppColors.fgA08, width: 1),
      ),
      child: Row(
        children: [
          _SegmentItem(
            label: '둘러보기',
            count: catalogCount,
            isActive: segment == _SearchSegment.browse,
            onTap: () => onChanged(_SearchSegment.browse),
          ),
          _SegmentItem(
            label: '내 Funnel',
            count: myCount,
            isActive: segment == _SearchSegment.mine,
            onTap: () => onChanged(_SearchSegment.mine),
          ),
        ],
      ),
    );
  }
}

class _SegmentItem extends StatelessWidget {
  const _SegmentItem({
    required this.label,
    required this.count,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(vertical: AppTokens.s2),
          decoration: BoxDecoration(
            color: isActive ? AppColors.bg2 : Colors.transparent,
            borderRadius: AppTokens.brPill,
          ),
          alignment: Alignment.center,
          child: Text(
            '$label · $count',
            style: AppTypography.bodySm(
              isActive ? AppColors.fg : AppColors.fg2,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Empty state ────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.segment,
    required this.query,
    required this.onCreate,
  });

  final _SearchSegment segment;
  final String query;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    if (query.isNotEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.s6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.search_off, color: AppColors.fg3, size: 48),
              const SizedBox(height: AppTokens.s3),
              Text(
                '"$query"에 맞는 Funnel이 없습니다.',
                style: AppTypography.body(AppColors.fg2),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    if (segment == _SearchSegment.mine) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.s6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: AppColors.emberA20,
                  borderRadius: AppTokens.brXl,
                ),
                child: const Icon(
                  Icons.add_circle_outline,
                  color: AppColors.accent,
                  size: 32,
                ),
              ),
              const SizedBox(height: AppTokens.s4),
              Text('아직 만든 Funnel이 없습니다',
                  style: AppTypography.h6(AppColors.fg)),
              const SizedBox(height: AppTokens.s2),
              Text(
                '관심사를 한 곳에 묶어\n나만의 Funnel을 만들어 보세요.',
                style: AppTypography.body(AppColors.fg2),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTokens.s5),
              GestureDetector(
                onTap: onCreate,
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
                    '+ 새 Funnel 만들기',
                    style: AppTypography.body(AppColors.paper),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
