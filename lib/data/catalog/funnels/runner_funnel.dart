// Runner Funnel — Running · Fitness · Marathon
// 카드 3개: Strava Recent Run, Spotify Running Mix, YouTube Marathon Recap

import '../../models/funnel.dart';
import '../../models/funnel_block.dart';
import '../../models/block_item.dart';

const runnerFunnel = Funnel(
  id: 'runner',
  name: '러닝 패널',
  subtitle: 'Strava · Spotify · YouTube',
  blocks: [
    FunnelBlock(
      type: 'strava',
      platform: 'Strava',
      title: 'Recent Run',
      description: '오늘 달린 코스와 페이스',
      url: 'https://www.strava.com/dashboard',
      tags: ['running', 'map'],
      items: [
        BlockItem(
          title: 'Morning 5K',
          subtitle: '5.0 km · 26:30',
          url: 'https://www.strava.com/dashboard',
        ),
        BlockItem(
          title: 'Evening Tempo Run',
          subtitle: '8.2 km · 41:15',
          url: 'https://www.strava.com/dashboard',
        ),
        BlockItem(
          title: 'Long Run Sunday',
          subtitle: '15.0 km · 1:22:10',
          url: 'https://www.strava.com/dashboard',
        ),
      ],
    ),
    FunnelBlock(
      type: 'music',
      platform: 'Spotify',
      title: 'Running Mix',
      description: 'BPM 160–180 · 한강에서 러닝할 때 듣는 노래',
      url: 'https://open.spotify.com/search/running%20mix',
      tags: ['running', 'bpm'],
      items: [
        BlockItem(
          title: 'Running Hits (EN)',
          subtitle: 'Pop / dance · playlist search',
          url: 'https://open.spotify.com/search/running%20hits%20playlist',
        ),
        BlockItem(
          title: 'Workout Beats',
          subtitle: 'High-energy · English mix',
          url: 'https://open.spotify.com/search/workout%20beats%20english',
        ),
        BlockItem(
          title: 'Eye of the Tiger',
          subtitle: 'Survivor · BPM 168',
          url: 'https://open.spotify.com/search/eye+of+the+tiger',
        ),
        BlockItem(
          title: 'Lose Yourself',
          subtitle: 'Eminem · BPM 171',
          url: 'https://open.spotify.com/search/lose+yourself+eminem',
        ),
        BlockItem(
          title: 'Stronger',
          subtitle: 'Kanye West · BPM 178',
          url: 'https://open.spotify.com/search/stronger+kanye',
        ),
      ],
    ),
    FunnelBlock(
      type: 'video',
      platform: 'YouTube',
      title: 'Marathon Recap',
      description: '마라톤 영상과 폼 분석',
      url: 'https://www.youtube.com/results?search_query=marathon+recap',
      tags: ['marathon', 'form'],
      items: [
        BlockItem(
          title: 'Boston Marathon 2024',
          subtitle: 'Full Race Highlights',
          url: 'https://www.youtube.com/results?search_query=boston+marathon+2024',
        ),
        BlockItem(
          title: 'Perfect Running Form',
          subtitle: 'Biomechanics Guide',
          url: 'https://www.youtube.com/results?search_query=perfect+running+form',
        ),
        BlockItem(
          title: 'Sub-3 Hour Training',
          subtitle: 'Marathon Plan Breakdown',
          url: 'https://www.youtube.com/results?search_query=sub+3+hour+marathon+training',
        ),
      ],
    ),
  ],
);
