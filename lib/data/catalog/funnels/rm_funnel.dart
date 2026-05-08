// RM Funnel — Art · Jazz · Philosophy
// 카드 3개: Spotify Jazz/R&B, YouTube Museum Interview, 밀리의 서재 철학 에세이

import '../../models/funnel.dart';
import '../../models/funnel_block.dart';
import '../../models/block_item.dart';

const rmFunnel = Funnel(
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
      tags: ['jazz', 'rnb', 'music'],
      items: [
        BlockItem(
          title: 'So What',
          subtitle: 'Miles Davis',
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
      tags: ['art', 'museum', 'interview'],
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
      tags: ['philosophy', 'essay', 'books'],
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
