import 'package:design_system/screens/report/report_analysis_samples.dart';
import 'package:design_system/screens/report/report_analysis_view.dart';
import 'package:design_system/screens/report/report_home_option_sheet.dart';
import 'package:design_system/screens/report/report_home_samples.dart';
import 'package:design_system/screens/report/report_home_sheet_overlay.dart';
import 'package:flutter/material.dart';

import '../preview_state.dart';
import '../screen_entry.dart';

/// 기록 분석 — Figma 02.0.CategoryHome_Report_Analysis_*
const reportAnalysisEntries = <ScreenEntry>[
  ScreenEntry(
    no: '02.0',
    name: '02.0.CategoryHome_Report_Analysis',
    menu: 'report',
    screen: 'analysis',
    view: 'ReportAnalysisView',
    states: [
      'score',
      'driverDistance',
      'fairway',
      'gir',
      'parSave',
      'putting',
      'parSaveSheetProduct',
      'parSaveSheetCount',
    ],
    figmaNodeIds: {
      'score': '37869:27429',
      'driverDistance': '37869:27589',
      'fairway': '37869:27769',
      'gir': '37869:27872',
      'parSave': '37869:27948',
      'putting': '37869:28163',
      'parSaveSheetProduct': '37869:28016',
      'parSaveSheetCount': '37869:28089',
    },
    builder: _analysis,
    golden: 'test/golden/screens/report/report_analysis_view_golden_test.dart',
    note:
        '기록 카드 6칸 = 상태 6개 · 시트는 리포트 홈 시트 재사용 · '
        '[추정] 제품 ▾ → 제품 선택, 횟수 ▾ → 횟수 선택 · '
        '시안 없음: 빈 상태 · 로딩 · 에러 · 공유 · 유형 · 날짜순 · 18홀 · 9홀 거르기',
  ),
];

enum _Sheet { product, count }

Widget _sheet(_Sheet sheet, VoidCallback onClose) => ReportHomeSheetOverlay(
  onDimTap: onClose,
  sheet: _sheetBody(sheet, onClose),
);

/// 시트만 (딤 없이) — 눌러서 열 때 nav.showSheet 에 넘김
Widget _sheetBody(_Sheet sheet, VoidCallback onClose) => ReportHomeOptionSheet(
  data: sheet == _Sheet.product
      ? ReportHomeSamples.productSheet
      : ReportHomeSamples.countSheet,
  onOptionTap: (_) => onClose(),
  onCloseTap: onClose,
);

Widget _analysis(BuildContext context, String state, PreviewNav nav) {
  final sheet = switch (state) {
    'parSaveSheetProduct' => _Sheet.product,
    'parSaveSheetCount' => _Sheet.count,
    _ => null,
  };
  final tab = sheet != null
      ? ReportAnalysisSamples.tabNames.indexOf('parSave')
      : ReportAnalysisSamples.tabNames.indexOf(state).clamp(0, 5);

  // ── 인터랙션 시작: 바텀시트 열림 (허브 AppBottomSheet.show — 아래에서 올라옴 · 딤 서서히) ──
  void open(_Sheet s) => nav.showSheet<void>(
    (ctx) => _sheetBody(s, () => Navigator.of(ctx).pop()),
  );
  // ── 인터랙션 끝: 바텀시트 열림 ──

  // 같은 화면 안의 변화 — nav.replace 대신 PreviewState 로 값만 바꿈 (스크롤 · 위젯 유지, 실제 앱 Cubit 과 같은 방식)
  final view = PreviewState<int>(
    initial: tab,
    builder: (context, t, update) => ReportAnalysisView(
      data: ReportAnalysisSamples.tabList[t],
      onBackTap: nav.back,
      onShareTap: () => nav.noDesign('공유'),
      onSortTap: (i) {
        if (i == ReportAnalysisSamples.productSortIndex) {
          open(_Sheet.product);
        } else if (i == ReportAnalysisSamples.countSortIndex) {
          open(_Sheet.count);
        } else {
          nav.noDesign(
            '${ReportAnalysisSamples.tabList[t].sortList[i].text} 거르기',
          );
        }
      },
      onStatTap: update,
    ),
  );

  if (sheet == null) return view;
  return Stack(
    children: [
      view,
      _sheet(sheet, () => nav.replace('/report/analysis?state=parSave')),
    ],
  );
}
