import 'package:design_system/screens/report/report_scorecard_detail_samples.dart';
import 'package:design_system/screens/report/report_scorecard_detail_view.dart';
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

/// 프로필 사진은 비동기로 읽힘 — 찍기 전에 미리 읽어 둔다
Future<void> _loadImages(WidgetTester tester) async {
  await tester.runAsync(() async {
    final context = tester.element(find.byType(ReportScorecardDetailView));
    for (final image in <String>[]) {
      await precacheImage(AssetImage(image), context);
    }
  });
  await tester.pumpAndSettle();
}

void main() {
  final cases = {
    'stroke18H': (
      ReportScorecardDetailSamples.stroke18H,
      3283.0,
      '37869:29855',
    ),
    'team': (ReportScorecardDetailSamples.team, 2316.0, '37869:29993'),
    'stroke9H': (ReportScorecardDetailSamples.stroke9H, 2987.0, '37869:30114'),
  };
  for (final MapEntry(key: state, value: (data, height, node))
      in cases.entries) {
    testWidgets('report_scorecard_detail $state ($node)', (tester) async {
      await loadAppFonts();
      await pumpScreen(
        tester,
        _withStatusBar(ReportScorecardDetailView(data: data)),
        height: height,
      );
      await _loadImages(tester);
      if (state == 'team') {
        // 시안: 둘째 팀(Team EPIC) 인원 칩을 눌러 팀원 목록이 열린 모습
        await tester.tap(find.text('6명').at(1));
        await tester.pumpAndSettle();
      }
      // 팀원 목록은 화면 위 Overlay 에 그려지므로 앱 전체를 찍는다
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/report_scorecard_detail_$state.png'),
      );
    });
  }
}
