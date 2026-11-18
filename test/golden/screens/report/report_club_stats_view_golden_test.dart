import 'package:design_system/screens/report/report_club_stats_option_sheet.dart';
import 'package:design_system/screens/report/report_club_stats_samples.dart';
import 'package:design_system/screens/report/report_club_stats_view.dart';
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

/// 골든 파일 이름은 snake_case (ballSpeed → ball_speed)
String _snake(String s) =>
    s.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}');

const _sheetKey = ValueKey('report_club_stats_sheet');

/// 시트 시안 — sidespin 화면 위에 클럽 · 횟수 시트
Widget _sheet(ReportClubStatsOptionSheetData sheet) => Stack(
  key: _sheetKey,
  children: [
    ReportClubStatsView(data: ReportClubStatsSamples.sidespin),
    ReportHomeSheetOverlay(sheet: ReportClubStatsOptionSheet(data: sheet)),
  ],
);

void main() {
  // 상태 · Figma 노드 · 값 · 프레임 높이
  final cases = [
    ('distance', '37869:26032', ReportClubStatsSamples.distance, 856.0),
    ('carry', '37869:26131', ReportClubStatsSamples.carry, 856.0),
    ('ballSpeed', '37869:26230', ReportClubStatsSamples.ballSpeed, 856.0),
    ('maxHeight', '37869:26329', ReportClubStatsSamples.maxHeight, 856.0),
    ('launchAngle', '37869:26428', ReportClubStatsSamples.launchAngle, 856.0),
    (
      'directionAngle',
      '37869:26530',
      ReportClubStatsSamples.directionAngle,
      856.0,
    ),
    ('backspin', '37869:26632', ReportClubStatsSamples.backspin, 856.0),
    ('sidespin', '37869:26734', ReportClubStatsSamples.sidespin, 856.0),
    ('empty', '37869:27060', ReportClubStatsSamples.empty, 956.0),
  ];

  for (final (state, node, data, height) in cases) {
    testWidgets('report_club_stats $state ($node)', (tester) async {
      await loadAppFonts();
      await pumpScreen(
        tester,
        _withStatusBar(ReportClubStatsView(data: data)),
        height: height,
      );
      await expectLater(
        find.byType(ReportClubStatsView),
        matchesGoldenFile('goldens/report_club_stats_${_snake(state)}.png'),
      );
    });
  }

  final sheets = [
    ('sidespinSheetCount', '37869:26836', ReportClubStatsSamples.countSheet),
    ('sidespinSheetHandle', '37869:26946', ReportClubStatsSamples.clubSheet),
  ];

  for (final (state, node, sheet) in sheets) {
    testWidgets('report_club_stats $state ($node)', (tester) async {
      await loadAppFonts();
      await pumpScreen(tester, _withStatusBar(_sheet(sheet)));
      await expectLater(
        find.byKey(_sheetKey),
        matchesGoldenFile('goldens/report_club_stats_${_snake(state)}.png'),
      );
    });
  }
}
