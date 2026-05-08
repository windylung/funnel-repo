// HomeTab — Funnel PageView + 애니메이션 오브 배경
//
// Stack 레이어 순서:
//   1. AnimatedOrbBackground  ← 퍼널 간 스와이프 시 부드럽게 보간
//   2. PageView (FunnelHomePage)  ← 콘텐츠만, 배경 투명 + 길게누르기 액션
//   3. SearchButton (우상단)
//   4. DotIndicator (하단, funnels ≥ 2)

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/funnel.dart';
import '../../state/my_funnels_controller.dart';
import '../builder/funnel_action_sheet.dart';
import '../builder/funnel_editor_launcher.dart';
import '../search/search_tab.dart';
import 'funnel_home_page.dart';
import 'widgets/animated_orb_background.dart';
import 'widgets/orb_config.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key, required this.controller});

  final MyFunnelsController controller;

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  final _pageController = PageController();
  int _currentPage = 0;

  static const double _indicatorAreaHeight = 40;

  /// ids → 통합 resolve()로 catalog/custom 모두 처리
  List<Funnel> _resolveAll(List<String> ids) {
    return ids
        .map((id) => widget.controller.resolve(id))
        .whereType<Funnel>()
        .toList();
  }

  void _openSearch() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SearchTab(controller: widget.controller),
      ),
    );
  }

  Future<void> _openCreator() {
    return openFunnelCreator(context, controller: widget.controller);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ));

    final topPadding = MediaQuery.of(context).padding.top;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final funnels = _resolveAll(widget.controller.ids);

        if (_currentPage >= funnels.length && funnels.isNotEmpty) {
          _currentPage = funnels.length - 1;
        }

        final showIndicator = funnels.length > 1;
        final contentBottomInset =
            showIndicator ? _indicatorAreaHeight + bottomPadding : 0.0;

        // 퍼널 ID로 색상 팔레트를 고른 뒤,
        // 추가 순서(index)에 따라 코어/미드 위치를 골든 앵글로 분배.
        // → 같은 ID라도 위치는 인덱스만으로 결정되어, 매 스와이프마다
        //   확실히 다른 방향으로 코어가 미끄러진다.
        final orbConfigs = funnels.isEmpty
            ? [FunnelOrbThemes.fallback]
            : funnels.asMap().entries.map((entry) {
                return _withIndexedCorePosition(
                  FunnelOrbThemes.forId(entry.value.id),
                  entry.key,
                );
              }).toList();

        return Scaffold(
          backgroundColor: AppColors.bg,
          body: Stack(
            children: [
              AnimatedOrbBackground(
                pageController: _pageController,
                configs: orbConfigs,
                baseSize: MediaQuery.of(context).size.width * 1.35,
              ),

              funnels.isEmpty
                  ? _EmptyHomeBody(
                      bottomPadding: bottomPadding,
                      onCreate: _openCreator,
                      onBrowse: _openSearch,
                    )
                  : PageView.builder(
                      controller: _pageController,
                      itemCount: funnels.length,
                      onPageChanged: (i) =>
                          setState(() => _currentPage = i),
                      itemBuilder: (context, index) {
                        final funnel = funnels[index];
                        return GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onLongPress: () => showFunnelActionSheet(
                            context,
                            funnel: funnel,
                            controller: widget.controller,
                          ),
                          child: FunnelHomePage(
                            funnel: funnel,
                            bottomContentInset: contentBottomInset,
                          ),
                        );
                      },
                    ),

              Positioned(
                top: topPadding + AppTokens.s2,
                right: AppTokens.s4,
                child: _SearchButton(onTap: _openSearch),
              ),

              if (showIndicator)
                Positioned(
                  bottom: bottomPadding + AppTokens.s3,
                  left: 0,
                  right: 0,
                  child: _DotIndicator(
                    count: funnels.length,
                    currentIndex: _currentPage,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ── 인덱스 기반 코어 위치 ───────────────────────────────────────
//
// 인덱스마다 다른 방향으로 코어가 위치하도록 골든 앵글(≈137.5°)을 사용.
// 골든 앵글은 자연수 회전 시 같은 위치가 거의 반복되지 않아 시각적으로
// 가장 다채로운 분포를 만든다.

const double _goldenAngle = 2.39996323; // radians (≈137.5°)
const double _coreRadius = 0.55; // 코어 이동 반지름 (오브 반지름 대비)
const double _midRadius = 0.18; // 미드 이동 반지름

OrbConfig _withIndexedCorePosition(OrbConfig base, int index) {
  final coreAngle = index * _goldenAngle;
  // 미드는 코어와 살짝 다른 각도(역방향 분리)로 두어 입체감 ↑
  final midAngle = coreAngle + math.pi * 0.85;

  return base.copyWith(
    coreDx: math.cos(coreAngle) * _coreRadius,
    coreDy: math.sin(coreAngle) * _coreRadius,
    midDx: math.cos(midAngle) * _midRadius,
    midDy: math.sin(midAngle) * _midRadius,
  );
}

// ── 검색 버튼 ─────────────────────────────────────────────────────

class _SearchButton extends StatelessWidget {
  const _SearchButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.bgA60,
          borderRadius: AppTokens.brPill,
          border: Border.all(color: AppColors.fgA12, width: 1),
        ),
        child: const Icon(Icons.search, color: AppColors.fg1, size: 20),
      ),
    );
  }
}

// ── 하단 도트 인디케이터 ──────────────────────────────────────────

class _DotIndicator extends StatelessWidget {
  const _DotIndicator({required this.count, required this.currentIndex});

  final int count;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isActive = i == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          width: isActive ? 20 : 6,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: isActive ? AppColors.accent : AppColors.fgA25,
            borderRadius: AppTokens.brPill,
          ),
        );
      }),
    );
  }
}

// ── 빈 홈 ────────────────────────────────────────────────────────

class _EmptyHomeBody extends StatelessWidget {
  const _EmptyHomeBody({
    required this.bottomPadding,
    required this.onCreate,
    required this.onBrowse,
  });

  final double bottomPadding;
  final VoidCallback onCreate;
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppTokens.s6,
          0,
          AppTokens.s6,
          bottomPadding,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: AppColors.emberA20,
                borderRadius: AppTokens.brXl,
              ),
              child: const Icon(
                Icons.dashboard_customize_outlined,
                color: AppColors.accent,
                size: 36,
              ),
            ),
            const SizedBox(height: AppTokens.s5),
            Text(
              '나만의 Funnel을 만들어보세요',
              style: AppTypography.h5(AppColors.fg),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTokens.s3),
            Text(
              '관심사를 한 곳에 묶어\n나만의 Funnel을 큐레이션할 수 있어요.',
              style: AppTypography.body(AppColors.fg2),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTokens.s5),

            // primary: 새 Funnel
            GestureDetector(
              onTap: onCreate,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTokens.s6,
                  vertical: AppTokens.s3,
                ),
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: AppTokens.brPill,
                  boxShadow: AppTokens.shadowLg,
                ),
                child: Text(
                  '+ 새 Funnel 만들기',
                  style: AppTypography.bodyLg(AppColors.paper),
                ),
              ),
            ),
            const SizedBox(height: AppTokens.s3),

            // secondary: 둘러보기
            GestureDetector(
              onTap: onBrowse,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTokens.s4,
                  vertical: AppTokens.s2,
                ),
                child: Text(
                  '카탈로그 둘러보기',
                  style: AppTypography.body(AppColors.accent),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
