// AnimatedOrbBackground — PageController를 구독해 퍼널 간 오브를 실시간 보간
//
// 렌더 구조 (이미지 참조: Shape1 · Shape2 · Shape3):
//   Shape 1 (outer halo): scale 1.1, blur = size × 0.32, 확산된 외곽 글로우
//   Shape 2 (mid circle):  scale 0.85, blur = size × 0.20, 중간 오렌지 원
//   Shape 3 (core):        scale 0.55, blur = size × 0.14, 밝은 코어

import 'dart:ui';
import 'package:flutter/material.dart';
import 'orb_config.dart';

class AnimatedOrbBackground extends StatefulWidget {
  const AnimatedOrbBackground({
    super.key,
    required this.pageController,
    required this.configs,
    this.baseSize = 520,
  });

  final PageController pageController;
  final List<OrbConfig> configs;

  /// 오브 기본 크기 (px). 화면에 맞게 크게 잡아야 배경을 가득 채움.
  final double baseSize;

  @override
  State<AnimatedOrbBackground> createState() => _AnimatedOrbBackgroundState();
}

class _AnimatedOrbBackgroundState extends State<AnimatedOrbBackground> {
  double _page = 0;

  @override
  void initState() {
    super.initState();
    widget.pageController.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(AnimatedOrbBackground old) {
    super.didUpdateWidget(old);
    if (old.pageController != widget.pageController) {
      old.pageController.removeListener(_onScroll);
      widget.pageController.addListener(_onScroll);
    }
  }

  @override
  void dispose() {
    widget.pageController.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    if (!widget.pageController.hasClients) return;
    final page = widget.pageController.page ?? 0;
    if ((page - _page).abs() > 0.0005) {
      setState(() => _page = page);
    }
  }

  OrbConfig _currentConfig() {
    if (widget.configs.isEmpty) return FunnelOrbThemes.fallback;
    if (widget.configs.length == 1 || _page <= 0) return widget.configs.first;

    final floor = _page.floor().clamp(0, widget.configs.length - 2);
    final t = (_page - floor).clamp(0.0, 1.0);
    return OrbConfig.lerp(widget.configs[floor], widget.configs[floor + 1], t);
  }

  @override
  Widget build(BuildContext context) {
    final config = _currentConfig();
    final size   = MediaQuery.of(context).size;
    final orbSize = widget.baseSize * config.scale;

    // 화면 중앙 기준 dx/dy 오프셋으로 오브 위치 계산
    final centerX = size.width  * 0.5 + config.dx * size.width  * 0.5;
    final centerY = size.height * 0.5 + config.dy * size.height * 0.5;
    final left = centerX - orbSize * 0.5;
    final top  = centerY - orbSize * 0.5;

    return Positioned(
      left: left,
      top:  top,
      child: Opacity(
        opacity: config.opacity,
        child: SizedBox(
          width:  orbSize,
          height: orbSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Shape 1 — outer halo (오브 중앙 고정)
              _OrbLayer(
                size: orbSize,
                scale: 1.1,
                blur: orbSize * 0.32,
                color1: config.outer1,
                color2: config.outer2,
                stop1: 0.0,
                stop2: 0.55,
                stop3: 0.78,
                layerOpacity: 0.95,
              ),
              // Shape 2 — mid circle (mid 오프셋 적용)
              _OrbLayer(
                size: orbSize,
                scale: 0.85,
                blur: orbSize * 0.20,
                color1: config.mid1,
                color2: config.mid2,
                stop1: 0.0,
                stop2: 0.60,
                stop3: 0.82,
                offset: Offset(
                  orbSize * 0.5 * config.midDx,
                  orbSize * 0.5 * config.midDy,
                ),
              ),
              // Shape 3 — core (노란 코어, core 오프셋 적용 → 스와이프 패럴랙스)
              _OrbLayer(
                size: orbSize,
                scale: 0.55,
                blur: orbSize * 0.14,
                color1: config.core1,
                color2: config.core2,
                stop1: 0.0,
                stop2: 0.50,
                stop3: 0.78,
                offset: Offset(
                  orbSize * 0.5 * config.coreDx,
                  orbSize * 0.5 * config.coreDy,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrbLayer extends StatelessWidget {
  const _OrbLayer({
    required this.size,
    required this.scale,
    required this.blur,
    required this.color1,
    required this.color2,
    required this.stop1,
    required this.stop2,
    required this.stop3,
    this.layerOpacity = 1.0,
    this.offset = Offset.zero,
  });

  final double size;
  final double scale;
  final double blur;
  final Color color1;
  final Color color2;
  final double stop1;
  final double stop2;
  final double stop3;
  final double layerOpacity;

  /// 오브 중심 기준 픽셀 오프셋 (스와이프 패럴랙스용)
  final Offset offset;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: offset,
      child: Transform.scale(
        scale: scale,
        child: ImageFiltered(
          imageFilter: ImageFilter.blur(
            sigmaX: blur,
            sigmaY: blur,
            tileMode: TileMode.decal,
          ),
          child: Opacity(
            opacity: layerOpacity,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [color1, color2, Colors.transparent],
                  stops: [stop1, stop2, stop3],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
