import 'package:design_system/screens/report/report_scorecard_share_assets.dart';
import 'package:design_system/screens/report/report_scorecard_share_samples.dart';
import 'package:design_system/screens/report/report_scorecard_share_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 시안 Statusbar 60 자리 — 골든에서만 기기 상단 inset 으로 넣어 시안과 위치를 맞춘다.
Widget _withStatusBar(Widget view) => Builder(
  builder: (context) {
    const top = EdgeInsets.only(top: 60);
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(padding: top, viewPadding: top),
      child: view,
    );
  },
);

/// 골든 파일 이름은 snake_case (layoutTeam → layout_team)
String _snake(String s) =>
    s.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}');

/// 배경 사진 · 레이아웃 썸네일은 비동기로 읽힘 — 찍기 전에 미리 읽어 둔다
Future<void> _loadImages(WidgetTester tester) async {
  await tester.runAsync(() async {
    final context = tester.element(find.byType(ReportScorecardShareView));
    for (final path in [
      ReportScorecardShareAssets.backgroundSample,
      ReportScorecardShareAssets.layoutA,
      ReportScorecardShareAssets.layoutB,
      ReportScorecardShareAssets.layoutC,
      ReportScorecardShareAssets.layoutD,
      ReportScorecardShareAssets.layoutE,
      ReportScorecardShareAssets.layoutF,
    ]) {
      await precacheImage(AssetImage(path), context);
    }
  });
  await tester.pumpAndSettle();
}

void main() {
  // 상태 · Figma 노드 · 프레임 높이
  final cases = [
    ('default', '37869:28592', 812.0),
    ('team', '37869:28762', 812.0),
    ('incomplete', '37869:28902', 812.0),
    ('background', '37869:29072', 837.0),
    ('layout', '37869:29136', 841.0),
    ('layoutTeam', '37869:29238', 841.0),
  ];

  for (final (state, node, height) in cases) {
    testWidgets('report_scorecard_share $state ($node)', (tester) async {
      await loadAppFonts();
      await pumpScreen(
        tester,
        _withStatusBar(
          ReportScorecardShareView(
            data: ReportScorecardShareSamples.stateMap[state]!,
          ),
        ),
        height: height,
      );
      await _loadImages(tester);
      await expectLater(
        find.byType(ReportScorecardShareView),
        matchesGoldenFile(
          'goldens/report_scorecard_share_${_snake(state)}.png',
        ),
      );
    });
  }
}
