import 'package:design_system/screens/report/report_home_sheet_overlay.dart';
import 'package:design_system/screens/report/report_shot_data_compare_view.dart';
import 'package:design_system/screens/report/report_shot_data_option_sheet.dart';
import 'package:design_system/screens/report/report_shot_data_records_view.dart';
import 'package:design_system/screens/report/report_shot_data_samples.dart';
import 'package:flutter/material.dart';

import '../screen_entry.dart';

/// 샷 데이터 — Figma 02.0.CategoryHome_Report_ShotData_*
/// 내기록 · 평균기록 비교는 탭으로 오가는 다른 화면이라 화면 뷰 2개
const reportShotDataEntries = <ScreenEntry>[
  ScreenEntry(
    no: '02.0',
    name: '02.0.CategoryHome_Report_ShotData_records',
    menu: 'report',
    screen: 'shot_data_records',
    view: 'ReportShotDataRecordsView',
    states: ['records'],
    figmaNodeIds: {'records': '37869:25642'},
    builder: _records,
    golden: 'test/golden/screens/report/report_shot_data_view_golden_test.dart',
    note: '탭 평균기록 비교 → /report/shot_data_compare · 시안 없음: 빈 상태 · 로딩 · 에러',
  ),
  ScreenEntry(
    no: '02.0',
    name: '02.0.CategoryHome_Report_ShotData_compare',
    menu: 'report',
    screen: 'shot_data_compare',
    view: 'ReportShotDataCompareView',
    states: ['compare', 'compare2', 'compareSheetLevel', 'compareSheetClub'],
    figmaNodeIds: {
      'compare': '37869:25771',
      'compare2': '37869:25771',
      'compareSheetLevel': '37869:25891',
      'compareSheetClub': '37869:25960',
    },
    builder: _compare,
    golden: 'test/golden/screens/report/report_shot_data_view_golden_test.dart',
    note:
        'compare2 = 긴 비교 상대 이름 · [추정] 이름 ▾ → 등급 시트 · '
        '시안 없음: 클럽 시트를 여는 곳 · 빈 상태 · 로딩 · 에러',
  ),
];

Widget _records(BuildContext context, String state, PreviewNav nav) {
  final data = ReportShotDataSamples.records;
  return ReportShotDataRecordsView(
    data: data,
    onBackTap: nav.back,
    onTabTap: (i) {
      if (i != data.selectedTabIndex) nav.replace('/report/shot_data_compare');
    },
  );
}

Widget _sheet(ReportShotDataOptionSheetData sheet, VoidCallback onClose) =>
    ReportHomeSheetOverlay(
      onDimTap: onClose,
      sheet: _sheetBody(sheet, onClose),
    );

/// 시트만 (딤 없이) — 눌러서 열 때 nav.showSheet 에 넘김
Widget _sheetBody(ReportShotDataOptionSheetData sheet, VoidCallback onClose) =>
    ReportShotDataOptionSheet(
      data: sheet,
      onOptionTap: (_) => onClose(),
      onCloseTap: onClose,
    );

Widget _compare(BuildContext context, String state, PreviewNav nav) {
  final sheet = switch (state) {
    'compareSheetLevel' => ReportShotDataSamples.levelSheet,
    'compareSheetClub' => ReportShotDataSamples.clubSheet,
    _ => null,
  };
  final data = state == 'compare'
      ? ReportShotDataSamples.compare
      : ReportShotDataSamples.compare2;

  final view = ReportShotDataCompareView(
    data: data,
    onBackTap: nav.back,
    onTabTap: (i) {
      if (i != data.selectedTabIndex) nav.replace('/report/shot_data_records');
    },
    // ── 인터랙션 시작: 바텀시트 열림 (허브 AppBottomSheet.show — 아래에서 올라옴 · 딤 서서히) ──
    onCompareTap: () => nav.showSheet<void>(
      (ctx) => _sheetBody(
        ReportShotDataSamples.levelSheet,
        () => Navigator.of(ctx).pop(),
      ),
    ),
    // ── 인터랙션 끝: 바텀시트 열림 ──
  );

  if (sheet == null) return view;
  return Stack(
    children: [
      view,
      _sheet(
        sheet,
        () => nav.replace('/report/shot_data_compare?state=compare2'),
      ),
    ],
  );
}
