import 'package:design_system/components/navigation/app_bottom_navigation.dart';
import 'package:design_system/screens/report/report_home_data_info_sheet.dart';
import 'package:design_system/screens/report/report_home_option_sheet.dart';
import 'package:design_system/screens/report/report_home_samples.dart';
import 'package:design_system/screens/report/report_home_sheet_overlay.dart';
import 'package:design_system/screens/report/report_home_view.dart';
import 'package:flutter/material.dart';

import '../preview_state.dart';
import '../screen_entry.dart';

/// 리포트 홈 — Figma 02.0.CategoryHome_Report_Screen
const reportHomeEntries = <ScreenEntry>[
  ScreenEntry(
    no: '02.0',
    name: '02.0.CategoryHome_Report_Screen',
    menu: 'report',
    screen: 'report_home',
    view: 'ReportHomeView',
    states: ['default', 'empty', 'sheetProduct', 'sheetCount', 'sheetDataInfo'],
    figmaNodeIds: {
      'default': '37869:29290',
      'empty': '37869:28478',
      'sheetProduct': '37869:29406',
      'sheetCount': '37869:29527',
      'sheetDataInfo': '37869:29649',
    },
    builder: _home,
    golden: 'test/golden/screens/report/report_home_view_golden_test.dart',
    note:
        '[추정] 제품 ▾ · Q 칩 → 제품 선택, 필터 칩 → 횟수 선택, ? → 데이터 집계 · '
        '시안 없음: 로딩 · 에러',
  ),
];

/// 정렬 칩 순서 → 여는 시트 ([추정])
const _productSortIndex = 0;
const _countSortIndex = 1;

enum _Sheet { product, count, dataInfo }

Widget _sheet(_Sheet sheet, VoidCallback onClose) => ReportHomeSheetOverlay(
  onDimTap: onClose,
  sheet: _sheetBody(sheet, onClose),
);

/// 시트만 (딤 없이) — 눌러서 열 때 nav.showSheet 에 넘김
Widget _sheetBody(_Sheet sheet, VoidCallback onClose) => switch (sheet) {
  _Sheet.product => ReportHomeOptionSheet(
    data: ReportHomeSamples.productSheet,
    onOptionTap: (_) => onClose(),
    onCloseTap: onClose,
  ),
  _Sheet.count => ReportHomeOptionSheet(
    data: ReportHomeSamples.countSheet,
    onOptionTap: (_) => onClose(),
    onCloseTap: onClose,
  ),
  _Sheet.dataInfo => ReportHomeDataInfoSheet(
    data: ReportHomeSamples.dataInfoSheet,
    onCloseTap: onClose,
  ),
};

Widget _home(BuildContext context, String state, PreviewNav nav) {
  final initial = state == 'empty'
      ? ReportHomeSamples.empty
      : ReportHomeSamples.home;

  // ── 인터랙션 시작: 바텀시트 열림 (허브 AppBottomSheet.show — 아래에서 올라옴 · 딤 서서히) ──
  void open(_Sheet sheet) => nav.showSheet<void>(
    (ctx) => _sheetBody(sheet, () => Navigator.of(ctx).pop()),
  );
  // ── 인터랙션 끝: 바텀시트 열림 ──

  final view = PreviewState<int>(
    initial: initial.selectedSortIndex,
    builder: (context, sort, update) => ReportHomeView(
      data: initial.copyWith(selectedSortIndex: sort),
      onTabTap: (i) {
        if (i != initial.selectedTabIndex) nav.replace('/report/training');
      },
      onHelpTap: () => open(_Sheet.dataInfo),
      onProductTap: () => open(_Sheet.product),
      onAdTap: () => nav.noDesign('광고'),
      onScorecardTap: (_) => nav.go('/report/scorecard_detail'),
      onAllViewTap: () => nav.go('/report/scorecard_list'),
      onSortTap: (i) {
        if (i == _productSortIndex) {
          open(_Sheet.product);
        } else if (i == _countSortIndex) {
          open(_Sheet.count);
        } else if (initial.sortList[i].hasArrow) {
          nav.noDesign('${initial.sortList[i].text} 선택');
        } else {
          // 화살표 없는 칩(18홀 · 9홀)은 고른 모양만 바뀜
          update(i);
        }
      },
      // 기록분석 줄 순서 = 기록분석 화면의 카드(탭) 순서
      onAnalysisTap: (i) =>
          nav.go('/report/analysis?state=${_analysisStates[i]}'),
      onNavigationTap: (tab) {
        if (tab != AppBottomNavigationTab.report) nav.noDesign(tab.name);
      },
      onQrTap: () => nav.noDesign('QR'),
    ),
  );

  final sheet = switch (state) {
    'sheetProduct' => _Sheet.product,
    'sheetCount' => _Sheet.count,
    'sheetDataInfo' => _Sheet.dataInfo,
    _ => null,
  };
  if (sheet == null) return view;
  return Stack(
    children: [view, _sheet(sheet, () => nav.replace('/report/report_home'))],
  );
}

/// 홈 기록분석 줄 → 기록분석 화면 상태
const _analysisStates = [
  'score',
  'driverDistance',
  'fairway',
  'gir',
  'parSave',
  'putting',
];
