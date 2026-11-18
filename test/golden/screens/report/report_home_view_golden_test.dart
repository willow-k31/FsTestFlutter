import 'package:design_system/screens/report/report_home_data_info_sheet.dart';
import 'package:design_system/screens/report/report_home_option_sheet.dart';
import 'package:design_system/screens/report/report_home_samples.dart';
import 'package:design_system/screens/report/report_home_sheet_overlay.dart';
import 'package:design_system/screens/report/report_home_view.dart';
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

/// 시트 시안의 바탕 화면 스크롤 — product · count 는 기록분석 칩이 보이게 841 내려 둠
Future<void> _scrollHome(WidgetTester tester, double dy) async {
  final scroll = find
      .descendant(
        of: find.byType(ReportHomeView),
        matching: find.byType(Scrollable),
      )
      .first;
  final state = tester.state<ScrollableState>(scroll);
  state.position.jumpTo(dy);
  await tester.pumpAndSettle();
}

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

const _sheetKey = ValueKey('report_home_sheet');

Widget _sheet(Widget sheet) => Stack(
  key: _sheetKey,
  children: [
    ReportHomeView(data: ReportHomeSamples.home),
    ReportHomeSheetOverlay(sheet: sheet),
  ],
);

void main() {
  testWidgets('report_home default (37869:29290)', (tester) async {
    await loadAppFonts();
    await pumpScreen(
      tester,
      _withStatusBar(ReportHomeView(data: ReportHomeSamples.home)),
      height: 1778,
    );
    await _loadImages(tester);
    await expectLater(
      find.byType(ReportHomeView),
      matchesGoldenFile('goldens/report_home_default.png'),
    );
  });

  testWidgets('report_home empty (37869:28478)', (tester) async {
    await loadAppFonts();
    await pumpScreen(
      tester,
      _withStatusBar(ReportHomeView(data: ReportHomeSamples.empty)),
      height: 1622,
    );
    await _loadImages(tester);
    await expectLater(
      find.byType(ReportHomeView),
      matchesGoldenFile('goldens/report_home_empty.png'),
    );
  });

  testWidgets('report_home sheetProduct (37869:29406)', (tester) async {
    await loadAppFonts();
    await pumpScreen(
      tester,
      _withStatusBar(
        _sheet(
          const ReportHomeOptionSheet(data: ReportHomeSamples.productSheet),
        ),
      ),
    );
    await _loadImages(tester);
    await _scrollHome(tester, 841);
    await expectLater(
      find.byKey(_sheetKey),
      matchesGoldenFile('goldens/report_home_sheet_product.png'),
    );
  });

  testWidgets('report_home sheetCount (37869:29527)', (tester) async {
    await loadAppFonts();
    await pumpScreen(
      tester,
      _withStatusBar(
        _sheet(const ReportHomeOptionSheet(data: ReportHomeSamples.countSheet)),
      ),
    );
    await _loadImages(tester);
    await _scrollHome(tester, 841);
    await expectLater(
      find.byKey(_sheetKey),
      matchesGoldenFile('goldens/report_home_sheet_count.png'),
    );
  });

  testWidgets('report_home sheetDataInfo (37869:29649)', (tester) async {
    await loadAppFonts();
    await pumpScreen(
      tester,
      _withStatusBar(
        _sheet(
          const ReportHomeDataInfoSheet(data: ReportHomeSamples.dataInfoSheet),
        ),
      ),
    );
    await _loadImages(tester);
    await expectLater(
      find.byKey(_sheetKey),
      matchesGoldenFile('goldens/report_home_sheet_data_info.png'),
    );
  });
}
