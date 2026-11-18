import 'package:design_system/screens/report/report_scorecard_filter_sheet.dart';
import 'package:design_system/screens/report/report_scorecard_list_view.dart';
import 'package:design_system/screens/report/report_scorecard_samples.dart';
import 'package:flutter/material.dart';

import '../preview_state.dart';
import '../screen_entry.dart';

/// 리포트 › 스코어카드 목록 — report_entries 에 합칠 한 줄
const reportScorecardEntries = <ScreenEntry>[
  ScreenEntry(
    no: '02.0',
    name: '02.0.CategoryHome_Report_Scorecard_list',
    menu: 'report',
    screen: 'scorecard_list',
    view: 'ReportScorecardListView',
    states: ['default', 'best1', 'empty', 'sheetType', 'sheetProduct'],
    figmaNodeIds: {
      'default': '37869:28288',
      'best1': '37869:28419',
      'empty': '37869:28456',
      'sheetType': '37869:28327',
      'sheetProduct': '37869:28374',
    },
    builder: _list,
    golden:
        'test/golden/screens/report/report_scorecard_list_view_golden_test.dart',
    note:
        '칩 유형 → 유형 시트 · 제품 → 제품 시트 (가정) · '
        '시안 없음: 로딩 · 에러 · 날짜순 정렬',
  ),
];

/// 칩 순서 → 열 시트 (시안 칩 '유형' 0 · 4, '제품' 1)
const _sheetOfSort = <int, String>{
  0: 'sheetType',
  1: 'sheetProduct',
  4: 'sheetType',
};

/// 고르기만 하는 칩 (18홀 · 9홀)
const _toggleSorts = {2, 3, 6, 7};

Widget _list(BuildContext context, String state, PreviewNav nav) {
  final initial = switch (state) {
    'best1' => ReportScorecardSamples.listBest1,
    'empty' => ReportScorecardSamples.listEmpty,
    _ => ReportScorecardSamples.list,
  };

  // ── 인터랙션 시작: 바텀시트 열림 (허브 AppBottomSheet.show — 아래에서 올라옴 · 딤 서서히) ──
  void openSheet(String sheetState) => nav.showSheet<void>(
    (ctx) => _sheet(
      sheetState,
      onClose: () => Navigator.of(ctx).pop(),
      layer: false,
    ),
  );
  // ── 인터랙션 끝: 바텀시트 열림 ──

  final view = PreviewState<Set<int>>(
    initial: const {},
    builder: (context, selected, update) => ReportScorecardListView(
      data: initial.copyWith(selectedSortIndexes: selected),
      onBackTap: nav.back,
      onAdTap: (_) => nav.noDesign('광고'),
      onBestTap: (_) => nav.go('/report/scorecard_detail'),
      onSortTap: (i) {
        final sheet = _sheetOfSort[i];
        if (sheet != null) {
          openSheet(sheet);
        } else if (_toggleSorts.contains(i)) {
          // 18홀 · 9홀은 고른 모양만 바뀜 (목록은 그대로)
          update(
            selected.contains(i)
                ? ({...selected}..remove(i))
                : {...selected, i},
          );
        } else {
          nav.noDesign(initial.sortList[i].text);
        }
      },
      onScorecardTap: (_, _) => nav.go('/report/scorecard_detail'),
    ),
  );
  if (state != 'sheetType' && state != 'sheetProduct') return view;
  return Stack(
    children: [
      view,
      _sheet(state, onClose: () => nav.replace('/report/scorecard_list')),
    ],
  );
}

/// 유형 · 제품 시트 — 항목을 누르면 체크가 바뀜, 닫기 · 딤은 닫힘
Widget _sheet(
  String state, {
  required VoidCallback onClose,
  bool layer = true,
}) {
  final initial = state == 'sheetProduct'
      ? ReportScorecardSamples.productSheet
      : ReportScorecardSamples.typeSheet;
  return PreviewState<List<bool>>(
    initial: initial.checkedList,
    builder: (context, checked, update) {
      final sheet = ReportScorecardFilterSheet(
        data: initial.copyWith(checkedList: checked),
        onCloseTap: onClose,
        // 라디오 — 누른 줄 하나만 고름
        onOptionTap: (i) =>
            update([for (var k = 0; k < checked.length; k++) k == i]),
      );
      // layer: false — 눌러서 열 때는 시트만 (딤 · 올라오는 움직임은 nav.showSheet)
      return layer
          ? ReportScorecardSheetLayer(onDimTap: onClose, sheet: sheet)
          : sheet;
    },
  );
}
