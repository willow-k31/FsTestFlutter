import 'package:design_system/screens/report/report_analysis_samples.dart';
import 'package:design_system/screens/report/report_analysis_view.dart';
import 'package:design_system/screens/report/report_home_option_sheet.dart';
import 'package:design_system/screens/report/report_home_samples.dart';
import 'package:design_system/screens/report/report_home_sheet_overlay.dart';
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

/// 골든 파일 이름은 snake_case (driverDistance → driver_distance)
String _snake(String s) =>
    s.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}');

const _sheetKey = ValueKey('report_analysis_sheet');

/// 시트 시안 — parSave 화면 위에 홈과 같은 제품 · 횟수 시트
Widget _sheet(ReportHomeOptionSheetData sheet) => Stack(
  key: _sheetKey,
  children: [
    ReportAnalysisView(data: ReportAnalysisSamples.parSave),
    ReportHomeSheetOverlay(sheet: ReportHomeOptionSheet(data: sheet)),
  ],
);

void main() {
  // 상태 · Figma 노드 · 프레임 높이
  final cases = [
    ('score', '37869:27429', ReportAnalysisSamples.score, 1146.5),
    (
      'driverDistance',
      '37869:27589',
      ReportAnalysisSamples.driverDistance,
      1038.5,
    ),
    ('fairway', '37869:27769', ReportAnalysisSamples.fairway, 1210.5),
    ('gir', '37869:27872', ReportAnalysisSamples.gir, 1114.5),
    ('parSave', '37869:27948', ReportAnalysisSamples.parSave, 906.5),
    ('putting', '37869:28163', ReportAnalysisSamples.putting, 1074.5),
  ];

  for (final (state, node, data, height) in cases) {
    testWidgets('report_analysis $state ($node)', (tester) async {
      await loadAppFonts();
      await pumpScreen(
        tester,
        _withStatusBar(ReportAnalysisView(data: data)),
        height: height,
      );
      await expectLater(
        find.byType(ReportAnalysisView),
        matchesGoldenFile('goldens/report_analysis_${_snake(state)}.png'),
      );
    });
  }

  testWidgets('report_analysis parSaveSheetProduct (37869:28016)', (
    tester,
  ) async {
    await loadAppFonts();
    await pumpScreen(
      tester,
      _withStatusBar(_sheet(ReportHomeSamples.productSheet)),
    );
    await expectLater(
      find.byKey(_sheetKey),
      matchesGoldenFile('goldens/report_analysis_par_save_sheet_product.png'),
    );
  });

  testWidgets('report_analysis parSaveSheetCount (37869:28089)', (
    tester,
  ) async {
    await loadAppFonts();
    await pumpScreen(
      tester,
      _withStatusBar(_sheet(ReportHomeSamples.countSheet)),
    );
    await expectLater(
      find.byKey(_sheetKey),
      matchesGoldenFile('goldens/report_analysis_par_save_sheet_count.png'),
    );
  });
}
