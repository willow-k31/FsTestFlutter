import 'package:design_system/screens/report/report_club_record_samples.dart';
import 'package:design_system/screens/report/report_club_record_view.dart';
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

void main() {
  // 상태 · Figma 노드 — 프레임 812 (내용은 더 길어 시안처럼 보이는 만큼만)
  final cases = [
    ('default', '37869:25597', ReportClubRecordSamples.record),
    ('empty', '37869:25619', ReportClubRecordSamples.empty),
  ];

  for (final (state, node, data) in cases) {
    testWidgets('report_club_record $state ($node)', (tester) async {
      await loadAppFonts();
      await pumpScreen(
        tester,
        _withStatusBar(ReportClubRecordView(data: data)),
      );
      await expectLater(
        find.byType(ReportClubRecordView),
        matchesGoldenFile('goldens/report_club_record_$state.png'),
      );
    });
  }
}
