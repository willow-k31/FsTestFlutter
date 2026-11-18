import 'package:design_system/screens/report/report_club_stats_option_sheet.dart';
import 'package:design_system/screens/report/report_club_stats_samples.dart';
import 'package:design_system/screens/report/report_club_stats_view.dart';
import 'package:design_system/screens/report/report_home_sheet_overlay.dart';
import 'package:flutter/material.dart';

import '../preview_state.dart';
import '../screen_entry.dart';

/// 클럽 측정 › 클럽별 통계 — Figma 02.0.CategoryHome_Report_Club_stats_*
const reportClubStatsEntries = <ScreenEntry>[
  ScreenEntry(
    no: '02.0',
    name: '02.0.CategoryHome_Report_Club_stats',
    menu: 'report',
    screen: 'club_stats',
    view: 'ReportClubStatsView',
    states: [
      'distance',
      'carry',
      'ballSpeed',
      'maxHeight',
      'launchAngle',
      'directionAngle',
      'backspin',
      'sidespin',
      'sidespinSheetCount',
      'sidespinSheetHandle',
      'empty',
    ],
    figmaNodeIds: {
      'distance': '37869:26032',
      'carry': '37869:26131',
      'ballSpeed': '37869:26230',
      'maxHeight': '37869:26329',
      'launchAngle': '37869:26428',
      'directionAngle': '37869:26530',
      'backspin': '37869:26632',
      'sidespin': '37869:26734',
      'sidespinSheetCount': '37869:26836',
      'sidespinSheetHandle': '37869:26946',
      'empty': '37869:27060',
    },
    builder: _clubStats,
    golden:
        'test/golden/screens/report/report_club_stats_view_golden_test.dart',
    note:
        '기록 카드 8칸 = 상태 8개 · [추정] 드라이버 ▾ → 클럽 선택, 최근 5회 ▾ → 횟수 선택 · '
        '[추정] 기록 탭 → 클럽 측정 기록 · '
        '시안 없음: 로딩 · 에러 · 그래프 누름 (11-18 시안: 칩은 클럽 · 횟수 두 개만)',
  ),
];

enum _Sheet { count, club }

Widget _sheet(_Sheet sheet, VoidCallback onClose) => ReportHomeSheetOverlay(
  onDimTap: onClose,
  sheet: _sheetBody(sheet, onClose),
);

/// 시트만 (딤 없이) — 눌러서 열 때 nav.showSheet 에 넘김
Widget _sheetBody(_Sheet sheet, VoidCallback onClose) =>
    ReportClubStatsOptionSheet(
      data: sheet == _Sheet.count
          ? ReportClubStatsSamples.countSheet
          : ReportClubStatsSamples.clubSheet,
      onOptionTap: (_) => onClose(),
    );

Widget _clubStats(BuildContext context, String state, PreviewNav nav) {
  final sheet = switch (state) {
    'sidespinSheetCount' => _Sheet.count,
    'sidespinSheetHandle' => _Sheet.club,
    _ => null,
  };
  final ReportClubStatsViewData data;
  if (state == 'empty') {
    data = ReportClubStatsSamples.empty;
  } else if (sheet != null) {
    data = ReportClubStatsSamples.sidespin;
  } else {
    final i = ReportClubStatsSamples.tabNames.indexOf(state);
    data = ReportClubStatsSamples.tabList[i < 0 ? 0 : i];
  }

  // ── 인터랙션 시작: 바텀시트 열림 (허브 AppBottomSheet.show — 아래에서 올라옴 · 딤 서서히) ──
  void open(_Sheet s) => nav.showSheet<void>(
    (ctx) => _sheetBody(s, () => Navigator.of(ctx).pop()),
  );
  // ── 인터랙션 끝: 바텀시트 열림 ──

  // 같은 화면 안의 변화 — nav.replace 대신 PreviewState 로 값만 바꿈 (스크롤 · 위젯 유지, 실제 앱 Cubit 과 같은 방식)
  final view = PreviewState<ReportClubStatsViewData>(
    initial: data,
    builder: (context, data, update) => ReportClubStatsView(
      data: data,
      onBackTap: nav.back,
      onTabTap: (i) {
        if (i != data.selectedTabIndex) nav.replace('/report/club_record');
      },
      onSortTap: (i) {
        if (i == ReportClubStatsSamples.clubSortIndex) {
          open(_Sheet.club);
        } else if (i == ReportClubStatsSamples.countSortIndex) {
          open(_Sheet.count);
        } else {
          nav.noDesign('${data.sortList[i].text} 거르기');
        }
      },
      // 빈 상태(가상 데이터)는 고르기 없음
      onStatTap: state == 'empty'
          ? null
          : (i) => update(ReportClubStatsSamples.tabList[i]),
    ),
  );

  if (sheet == null) return view;
  return Stack(
    children: [
      view,
      _sheet(sheet, () => nav.replace('/report/club_stats?state=sidespin')),
    ],
  );
}
