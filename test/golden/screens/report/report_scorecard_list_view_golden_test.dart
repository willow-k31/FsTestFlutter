import 'package:design_system/screens/report/report_scorecard_assets.dart';
import 'package:design_system/screens/report/report_scorecard_filter_sheet.dart';
import 'package:design_system/screens/report/report_scorecard_list_view.dart';
import 'package:design_system/screens/report/report_scorecard_samples.dart';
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

/// 시트 시안은 목록이 앱 바 아래로 올라간 모습 — '전체' 컨테이너가 화면 y 119
/// (시트 시안 con y -262 + 381). 뒤 화면은 기본 시안 기준이라 '전체' 컨테이너는
/// con y 388 (광고 90 + 베스트 298) → 스크롤 위치 = con 시작 140 + 388 - 119 = 409
const _sheetScrollOffset = 409.0;

const _sheetKey = ValueKey('sheet');

/// 광고 배너 이미지는 비동기로 읽힘 — 찍기 전에 미리 읽어 둔다
Future<void> _loadAdImage(WidgetTester tester) async {
  await tester.runAsync(() async {
    final context = tester.element(find.byType(ReportScorecardListView));
    await precacheImage(
      const AssetImage(ReportScorecardAssets.adBannerSample),
      context,
    );
  });
  await tester.pumpAndSettle();
}

Future<void> _scrollList(WidgetTester tester) async {
  final vertical = find.byWidgetPredicate(
    (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
  );
  tester
      .state<ScrollableState>(vertical.first)
      .position
      .jumpTo(_sheetScrollOffset);
  await tester.pumpAndSettle();
}

void main() {
  final cases = {
    'default': (ReportScorecardSamples.list, 1514.0, '37869:28288'),
    'best1': (ReportScorecardSamples.listBest1, 812.0, '37869:28419'),
    'empty': (ReportScorecardSamples.listEmpty, 831.0, '37869:28456'),
  };
  for (final MapEntry(key: state, value: (data, height, node))
      in cases.entries) {
    testWidgets('report_scorecard_list $state ($node)', (tester) async {
      await loadAppFonts();
      await pumpScreen(
        tester,
        _withStatusBar(ReportScorecardListView(data: data)),
        height: height,
      );
      await _loadAdImage(tester);
      await expectLater(
        find.byType(ReportScorecardListView),
        matchesGoldenFile('goldens/report_scorecard_list_$state.png'),
      );
    });
  }

  final sheets = {
    'sheetType': (ReportScorecardSamples.typeSheet, '37869:28327'),
    'sheetProduct': (ReportScorecardSamples.productSheet, '37869:28374'),
  };
  for (final MapEntry(key: state, value: (sheet, node)) in sheets.entries) {
    testWidgets('report_scorecard_list $state ($node)', (tester) async {
      await loadAppFonts();
      await pumpScreen(
        tester,
        _withStatusBar(
          Stack(
            key: _sheetKey,
            children: [
              ReportScorecardListView(data: ReportScorecardSamples.list),
              ReportScorecardSheetLayer(
                sheet: ReportScorecardFilterSheet(data: sheet),
              ),
            ],
          ),
        ),
      );
      await _loadAdImage(tester);
      await _scrollList(tester);
      await expectLater(
        find.byKey(_sheetKey),
        matchesGoldenFile('goldens/report_scorecard_list_$state.png'),
      );
    });
  }
}
