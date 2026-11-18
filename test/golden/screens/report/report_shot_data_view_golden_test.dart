import 'package:design_system/screens/report/report_home_sheet_overlay.dart';
import 'package:design_system/screens/report/report_shot_data_compare_view.dart';
import 'package:design_system/screens/report/report_shot_data_option_sheet.dart';
import 'package:design_system/screens/report/report_shot_data_records_view.dart';
import 'package:design_system/screens/report/report_shot_data_samples.dart';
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

const _key = ValueKey('report_shot_data');

/// 시트 시안 — 평균기록 비교(긴 이름) 위에 등급 · 클럽 시트
Widget _sheet(ReportShotDataOptionSheetData sheet) => Stack(
  children: [
    ReportShotDataCompareView(data: ReportShotDataSamples.compare2),
    ReportHomeSheetOverlay(sheet: ReportShotDataOptionSheet(data: sheet)),
  ],
);

void main() {
  // 상태 · Figma 노드 · 화면 — 프레임 812
  final cases = [
    (
      'records',
      '37869:25642',
      ReportShotDataRecordsView(data: ReportShotDataSamples.records),
    ),
    (
      'compare',
      '37869:25771',
      ReportShotDataCompareView(data: ReportShotDataSamples.compare),
    ),
    (
      'compare2',
      '37869:25771',
      ReportShotDataCompareView(data: ReportShotDataSamples.compare2),
    ),
    (
      'compare_sheet_level',
      '37869:25891',
      _sheet(ReportShotDataSamples.levelSheet),
    ),
    (
      'compare_sheet_club',
      '37869:25960',
      _sheet(ReportShotDataSamples.clubSheet),
    ),
  ];

  for (final (state, node, view) in cases) {
    testWidgets('report_shot_data $state ($node)', (tester) async {
      await loadAppFonts();
      await pumpScreen(
        tester,
        _withStatusBar(KeyedSubtree(key: _key, child: view)),
      );
      // 프로필 사진(PNG)을 미리 읽어 첫 골든에도 그려지게 함
      await tester.runAsync(() async {
        for (final e in find.byType(Image).evaluate()) {
          await precacheImage((e.widget as Image).image, e);
        }
      });
      await tester.pumpAndSettle();
      await expectLater(
        find.byKey(_key).first,
        matchesGoldenFile('goldens/report_shot_data_$state.png'),
      );
    });
  }
}
