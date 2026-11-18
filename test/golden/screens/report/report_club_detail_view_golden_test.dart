import 'package:design_system/screens/report/report_club_detail_samples.dart';
import 'package:design_system/screens/report/report_club_detail_view.dart';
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

/// Image.asset 은 테스트에서 비동기로 읽혀 첫 프레임에 비어 있다 — 실제로 읽은 뒤 다시 그림
Future<void> _loadImages(WidgetTester tester) async {
  await tester.runAsync(() async {
    for (final element in find.byType(Image).evaluate()) {
      final image = element.widget as Image;
      await precacheImage(image.image, element);
    }
  });
  await tester.pumpAndSettle();
}

const _nodeIds = {
  'shotHybrid': '37869:27160',
  'shotWood': '37869:27212',
  'shotIron8': '37869:27377',
  'targetDriver': '37869:27264',
  'targetHybrid4': '37869:27302',
  'targetIron8': '37869:27340',
};

void main() {
  for (final entry in ReportClubDetailSamples.stateMap.entries) {
    testWidgets('report_club_detail ${entry.key} (${_nodeIds[entry.key]})', (
      tester,
    ) async {
      await loadAppFonts();
      await pumpScreen(
        tester,
        _withStatusBar(ReportClubDetailView(data: entry.value)),
        height: 1104,
      );
      await _loadImages(tester);
      await expectLater(
        find.byType(ReportClubDetailView),
        matchesGoldenFile('goldens/report_club_detail_${entry.key}.png'),
      );
    });
  }
}
