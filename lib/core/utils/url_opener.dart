/// url_opener — Spotify / YouTube / 밀리 등은 앱 스킴·intent 우선, 실패 시 https.
///
/// 시도 순서(각 후보 URI마다):
///   1. externalNonBrowserApplication — 앱·유니버설 링크 우선
///   2. externalApplication
///   3. platformDefault (iOS Safari 등)

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'native_app_uris.dart';

Future<void> openUrl(BuildContext context, String rawUrl) async {
  final candidates = nativeLaunchCandidates(rawUrl);

  for (final uri in candidates) {
    if (await launchUrl(uri, mode: LaunchMode.externalNonBrowserApplication)) {
      return;
    }
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      return;
    }
    if (await launchUrl(uri, mode: LaunchMode.platformDefault)) {
      return;
    }
  }

  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('링크를 열 수 없습니다')),
    );
  }
}
