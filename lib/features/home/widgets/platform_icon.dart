// PlatformIcon — 플랫폼별 브랜드 아이콘 (SVG 인라인)
// Spotify  : 공식 브랜드 그린 #1DB954, 원형 + 3개 곡선 바
// YouTube  : 공식 브랜드 레드 #FF0000, 라운드 rect + 재생 버튼
// 밀리의 서재: 브랜드 오렌지 #FF5A35, 오픈북 실루엣
// Strava   : 브랜드 오렌지 #FC4C02, 체브론 심볼
// Runner 전용 타입(strava 등)은 단색 실루엣(브랜드 가이드 단순화).

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PlatformIcon extends StatelessWidget {
  const PlatformIcon({super.key, required this.type, this.size = 22});

  final String type;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.string(
      _svgFor(type),
      width: size,
      height: size,
    );
  }

  static String _svgFor(String type) => switch (type) {
        'music' => _spotify,
        'video' => _youtube,
        'books' => _millie,
        'strava' => _strava,
        'podcast' => _podcast,
        'apple_podcast' => _applePodcast,
        'racecheck' => _racecheck,
        'run_conditions' => _runConditions,
        'marathon' => _marathon,
        _ => _fallback,
      };

  // ── Spotify ──────────────────────────────────────────────────
  // 브랜드 가이드라인: 그린 원 + 3개 호형 흰색 바
  static const _spotify = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <circle cx="12" cy="12" r="12" fill="#1DB954"/>
  <path fill="white" d="
    M17.9 10.9
    C14.7 9 9.35 8.8 6.3 9.75
    a.9.9 0 1 1-.54-1.72
    C9.3 6.9 15.15 7.15 18.85 9.3
    a.9.9 0 0 1-.95 1.6z
    M17.8 13.7
    a.75.75 0 0 1-1.05.24
    C14.1 12.2 10 11.7 6.85 12.7
    a.75.75 0 0 1-.44-1.44
    C9.9 10.2 14.35 10.8 17.5 12.7
    a.75.75 0 0 1 .3 1z
    M16.6 16.45
    a.6.6 0 0 1-.82.2
    C13.5 15.2 10.5 14.9 7 15.7
    a.6.6 0 0 1-.28-1.17
    c3.8-.85 7.1-.5 9.63 1.14
    a.6.6 0 0 1 .25.78z
  "/>
</svg>
''';

  // ── YouTube ───────────────────────────────────────────────────
  // 브랜드 가이드라인: 레드 라운드 rect + 흰색 재생 삼각형
  static const _youtube = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <path fill="#FF0000" d="
    M23.5 6.2
    a3.02 3.02 0 0 0-2.12-2.12
    C19.5 3.5 12 3.5 12 3.5
    s-7.5 0-9.38.58
    A3.02 3.02 0 0 0 .5 6.2
    C0 8.09 0 12 0 12
    s0 3.91.5 5.8
    a3.02 3.02 0 0 0 2.12 2.12
    C4.5 20.5 12 20.5 12 20.5
    s7.5 0 9.38-.58
    a3.02 3.02 0 0 0 2.12-2.12
    C24 15.91 24 12 24 12
    s0-3.91-.5-5.8z
  "/>
  <path fill="white" d="M9.75 15.02 15.5 12l-5.75-3.02z"/>
</svg>
''';

  // ── 밀리의 서재 ───────────────────────────────────────────────
  // 브랜드 오렌지 배경 + 펼친 책 실루엣
  static const _millie = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <rect width="24" height="24" rx="5.5" fill="#FF5A35"/>
  <path fill="white" opacity="0.95" d="
    M12 6
    Q7 7.5 5 9
    L5 18
    Q7.5 16.5 12 18
    Q16.5 16.5 19 18
    L19 9
    Q17 7.5 12 6z
  "/>
  <rect x="11.4" y="6" width="1.2" height="12" fill="#FF5A35" opacity="0.55"/>
</svg>
''';

  // ── Strava-style (orange peak mark) ───────────────────────────
  static const _strava = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <circle cx="12" cy="12" r="12" fill="#FC4C02"/>
  <path fill="white" d="M8.2 16.5 12 7.8l2.2 4.4 1.6-3.1L18 16.5H8.2z"/>
</svg>
''';

  // ── Generic podcast (mic) ─────────────────────────────────────
  static const _podcast = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <rect width="24" height="24" rx="6" fill="#1DB954"/>
  <path fill="white" d="M12 6a3 3 0 0 1 3 3v4a3 3 0 1 1-6 0V9a3 3 0 0 1 3-3zm-1 12.2V18a1 1 0 0 0 2 0v-.2a5 5 0 0 0 4-4.9h-1.5a3.5 3.5 0 0 1-7 0H7a5 5 0 0 0 4 4.9z"/>
</svg>
''';

  // ── Apple Podcasts–style (purple + waves) ─────────────────────
  static const _applePodcast = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <rect width="24" height="24" rx="6" fill="#9933CC"/>
  <circle cx="12" cy="11" r="2.2" fill="white"/>
  <path fill="white" d="M7 14.5h1.2v3H7v-3zm4.4 0h1.2v3h-1.2v-3zm4.4 0H17v3h-1.2v-3z" opacity="0.95"/>
</svg>
''';

  // ── Race / finish (checkered arc) ─────────────────────────────
  static const _racecheck = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <rect width="24" height="24" rx="6" fill="#1E293B"/>
  <path fill="white" d="M4 14h2v2H4v-2zm4-2h2v4H8v-4zm4 1h2v3h-2v-3zm4-3h2v6h-2v-6zm4 2h2v4h-2v-4z" opacity="0.9"/>
  <path fill="#F59E0B" d="M4 10l4-3 4 3 4-2 4 2v1.5H4V10z"/>
</svg>
''';

  // ── Run conditions (sun + cloud) ──────────────────────────────
  static const _runConditions = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <rect width="24" height="24" rx="6" fill="#0EA5E9"/>
  <circle cx="9" cy="9" r="3" fill="#FDE047"/>
  <path fill="white" opacity="0.95" d="M7 17a4 4 0 0 1 7.7-1.3 3 3 0 0 1-.6 5.3H8a3 3 0 0 1-1-5z"/>
</svg>
''';

  // ── Marathon (medal ribbon) ──────────────────────────────────
  static const _marathon = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <rect width="24" height="24" rx="6" fill="#B45309"/>
  <circle cx="12" cy="10" r="4" fill="#FCD34D"/>
  <path fill="#92400E" d="M10 14h4v2h-1.5L12 18l-0.5-2H10v-2z"/>
</svg>
''';

  // ── fallback ─────────────────────────────────────────────────
  static const _fallback = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <circle cx="12" cy="12" r="12" fill="#847568"/>
  <path fill="white" d="M12 7a1.5 1.5 0 1 1 0 3 1.5 1.5 0 0 1 0-3zm-1 5h2v6h-2z"/>
</svg>
''';
}
