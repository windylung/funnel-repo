// 정적 Funnel 데이터.
// Runner 퍼널에서 [FunnelBlock.dataSourceKey]가 있으면 이후 Open-Meteo·AQI·일몰,
// 마라톤 RSS/스크래핑으로 내용을 채울 예정이다. 지금은 URL·카피만 정적이다.

import 'models/funnel.dart';
import 'models/funnel_block.dart';
import 'models/block_item.dart';

abstract final class FunnelData {
  static const Funnel rmFunnel = Funnel(
    id: 'rm',
    name: 'RM Funnel',
    subtitle: 'Art · Jazz · Philosophy',
    blocks: [
      FunnelBlock(
        type: 'music',
        platform: 'Spotify',
        title: 'Jazz / R&B Playlist',
        description: '차분한 감성과 예술적 분위기의 음악',
        url: 'https://open.spotify.com/search/jazz%20rnb',
        items: [
          BlockItem(
            title: 'So What',
            subtitle: 'Miles Davis',
            // Kind of Blue 앨범 수록곡 (Spotify 트랙 ID)
            url: 'https://open.spotify.com/track/4vLYewWIvqHfKtJDk8c8tq',
          ),
          BlockItem(
            title: "Round Midnight",
            subtitle: 'Thelonious Monk',
            url: 'https://open.spotify.com/track/3RauEVgRgj1IuWdJ9fDs58',
          ),
          BlockItem(
            title: 'My Favorite Things',
            subtitle: 'John Coltrane',
            url: 'https://open.spotify.com/track/4seiOcLKVRg6gCJkCiYQtq',
          ),
          BlockItem(
            title: 'Autumn Leaves',
            subtitle: 'Bill Evans',
            url: 'https://open.spotify.com/track/5zi7WsKlIiUXv09tbGLKsE',
          ),
          BlockItem(
            title: 'Blue in Green',
            subtitle: 'Miles Davis',
            url: 'https://open.spotify.com/track/4ftiwbwWOLFO2YiIODHnVV',
          ),
        ],
      ),
      FunnelBlock(
        type: 'video',
        platform: 'YouTube',
        title: 'Museum Interview',
        description: '현대미술과 창작자의 시선을 다룬 인터뷰',
        url: 'https://www.youtube.com/results?search_query=museum+interview',
        items: [
          BlockItem(
            title: 'The Artist Is Present',
            subtitle: 'Marina Abramović · MoMA',
            url: 'https://www.youtube.com/results?search_query=marina+abramovic+artist+is+present',
          ),
          BlockItem(
            title: 'Art and Freedom',
            subtitle: 'Ai Weiwei · TED',
            url: 'https://www.youtube.com/results?search_query=ai+weiwei+ted+talk',
          ),
          BlockItem(
            title: 'On Climate and Creation',
            subtitle: 'Olafur Eliasson · Tate',
            url: 'https://www.youtube.com/results?search_query=olafur+eliasson+tate',
          ),
          BlockItem(
            title: 'Beauty and the Everyday',
            subtitle: 'Kehinde Wiley · Gagosian',
            url: 'https://www.youtube.com/results?search_query=kehinde+wiley+interview',
          ),
        ],
      ),
      FunnelBlock(
        type: 'books',
        platform: '밀리의 서재',
        title: '철학 에세이',
        description: '일상과 예술을 다르게 바라보는 책',
        url: 'https://www.millie.co.kr/v3/search/result?searchKeyword=%EC%B2%A0%ED%95%99%EC%97%90%EC%84%B8%EC%9D%B4',
        items: [
          BlockItem(
            title: '철학의 위안',
            subtitle: '알랭 드 보통',
            url: 'https://www.millie.co.kr/v3/search/result?searchKeyword=%EC%B2%A0%ED%95%99%EC%9D%98+%EC%9C%84%EC%95%88',
          ),
          BlockItem(
            title: '소유냐 존재냐',
            subtitle: '에리히 프롬',
            url: 'https://www.millie.co.kr/v3/search/result?searchKeyword=%EC%86%8C%EC%9C%A0%EB%83%90+%EC%A1%B4%EC%9E%AC%EB%83%90',
          ),
          BlockItem(
            title: '미의 역사',
            subtitle: '움베르토 에코',
            url: 'https://www.millie.co.kr/v3/search/result?searchKeyword=%EB%AF%B8%EC%9D%98+%EC%97%AD%EC%82%AC',
          ),
          BlockItem(
            title: '예술이란 무엇인가',
            subtitle: '레프 톨스토이',
            url: 'https://www.millie.co.kr/v3/search/result?searchKeyword=%EC%98%88%EC%88%A0%EC%9D%B4%EB%9E%80+%EB%AC%B4%EC%97%87%EC%9D%B8%EA%B0%80',
          ),
        ],
      ),
    ],
  );

  static const Funnel runnerFunnel = Funnel(
    id: 'runner',
    name: 'Runner Funnel',
    subtitle: 'Strava · Pace · Race day',
    blocks: [
      FunnelBlock(
        type: 'strava',
        platform: 'Strava',
        title: '오늘의 활동',
        description: '거리 · 페이스 · 세그먼트',
        url: 'https://www.strava.com/',
        items: [
          BlockItem(
            title: '대시보드',
            subtitle: '최근 러닝',
            url: 'https://www.strava.com/dashboard',
          ),
          BlockItem(
            title: '세그먼트 탐색',
            subtitle: '근처 코스',
            url: 'https://www.strava.com/segments/explore',
          ),
          BlockItem(
            title: '클럽 찾기',
            subtitle: '크루 · 챌린지',
            url: 'https://www.strava.com/clubs/search',
          ),
          BlockItem(
            title: '하프 마라톤 훈련',
            subtitle: '목표 검색',
            url: 'https://www.strava.com/training',
          ),
        ],
      ),
      FunnelBlock(
        type: 'music',
        platform: 'Spotify',
        title: '러닝 플레이리스트',
        description: '템포 맞춤 비트',
        url: 'https://open.spotify.com/search/running%20playlist',
        items: [
          BlockItem(
            title: 'Stronger',
            subtitle: 'Kanye West',
            url: 'https://open.spotify.com/track/0j2T0R9dR9qdJYcB8IOMT0',
          ),
          BlockItem(
            title: 'Blinding Lights',
            subtitle: 'The Weeknd',
            url: 'https://open.spotify.com/track/0VjIjW4GlUZAMYd2vXMi3b',
          ),
          BlockItem(
            title: 'Titanium',
            subtitle: 'David Guetta · Sia',
            url: 'https://open.spotify.com/track/0BrI7Y5W4Ei2pPmmgjjFKJ',
          ),
          BlockItem(
            title: '러닝 검색',
            subtitle: '플레이리스트 더 보기',
            url: 'https://open.spotify.com/search/running%20workout',
          ),
        ],
      ),
      FunnelBlock(
        type: 'podcast',
        platform: 'Spotify Podcasts',
        title: '러닝 팟캐스트',
        description: '밀도 · 인터뷰 · 코칭',
        url: 'https://open.spotify.com/search/%EB%9F%AC%EB%8B%9D%20%ED%8C%9F%EC%BA%90%EC%8A%A4%ED%8A%B8',
        items: [
          BlockItem(
            title: '러닝 팟캐스트 (검색)',
            subtitle: '한국어 쇼',
            url:
                'https://open.spotify.com/search/%EB%9F%AC%EB%8B%9D%20%ED%8C%9F%EC%BA%90%EC%8A%A4%ED%8A%B8',
          ),
          BlockItem(
            title: 'Marathon Training',
            subtitle: '영어 코칭',
            url: 'https://open.spotify.com/search/marathon%20training%20podcast',
          ),
          BlockItem(
            title: 'Tempo run 이야기',
            subtitle: '검색',
            url: 'https://open.spotify.com/search/tempo%20run%20podcast',
          ),
          BlockItem(
            title: '인터벌 · 체력',
            subtitle: '검색',
            url: 'https://open.spotify.com/search/interval%20running%20podcast',
          ),
        ],
      ),
      FunnelBlock(
        type: 'apple_podcast',
        platform: 'Apple Podcasts',
        title: 'Apple 팟캐스트',
        description: '같은 주제, 다른 앱',
        url: 'https://podcasts.apple.com/kr/search?term=%EB%9F%AC%EB%8B%9D',
        items: [
          BlockItem(
            title: '러닝 검색',
            subtitle: '한국 스토어',
            url: 'https://podcasts.apple.com/kr/search?term=%EB%9F%AC%EB%8B%9D',
          ),
          BlockItem(
            title: 'Marathon',
            subtitle: '영어 검색',
            url: 'https://podcasts.apple.com/kr/search?term=marathon%20running',
          ),
          BlockItem(
            title: '10K · 하프',
            subtitle: '검색',
            url: 'https://podcasts.apple.com/kr/search?term=10k%20half%20marathon',
          ),
        ],
      ),
      FunnelBlock(
        type: 'racecheck',
        platform: 'RaceCheck',
        title: '대회 리뷰 · 탐색',
        description: '코스 · 보급 · 분위기 후기',
        url: 'https://racecheck.com/',
        items: [
          BlockItem(
            title: '대회 목록',
            subtitle: 'RaceCheck',
            url: 'https://racecheck.com/races/',
          ),
          BlockItem(
            title: '마라톤 리뷰',
            subtitle: '검색',
            url: 'https://racecheck.com/races/?q=marathon',
          ),
          BlockItem(
            title: '리뷰 작성',
            subtitle: '참가 기록',
            url: 'https://racecheck.com/',
          ),
        ],
      ),
      FunnelBlock(
        type: 'run_conditions',
        platform: '오늘 뛸 만한가',
        title: '날씨 · 미세먼지 · 일몰',
        description: '잠깐 확인하고 출발',
        dataSourceKey: 'open_meteo_bundle',
        url: 'https://www.weather.go.kr/w/index.do',
        items: [
          BlockItem(
            title: '기상청 날씨',
            subtitle: '단기예보',
            url: 'https://www.weather.go.kr/w/index.do',
          ),
          BlockItem(
            title: '에어코리아',
            subtitle: '미세먼지 · 초미세',
            url: 'https://airkorea.or.kr/web',
          ),
          BlockItem(
            title: '서울 일몰',
            subtitle: 'Time and Date',
            url: 'https://www.timeanddate.com/sun/south-korea/seoul',
          ),
          BlockItem(
            title: 'Open-Meteo',
            subtitle: 'API 문서 (개발용)',
            url: 'https://open-meteo.com/',
          ),
        ],
      ),
      FunnelBlock(
        type: 'marathon',
        platform: '다가오는 대회',
        title: '국내 마라톤 일정',
        description: '대회 사이트에서 최종 확인',
        dataSourceKey: 'marathon_feed',
        url: 'https://www.marathon.pe.kr/',
        items: [
          BlockItem(
            title: '서울국제마라톤',
            subtitle: '공식',
            url: 'https://www.seoulmarathon.com/',
          ),
          BlockItem(
            title: '마라톤 일정 허브',
            subtitle: 'Marathon.pe.kr',
            url: 'https://www.marathon.pe.kr/',
          ),
          BlockItem(
            title: '대회 후기 검색',
            subtitle: 'RaceCheck',
            url: 'https://racecheck.com/races/',
          ),
        ],
      ),
    ],
  );

  static const List<Funnel> all = [rmFunnel, runnerFunnel];
}
