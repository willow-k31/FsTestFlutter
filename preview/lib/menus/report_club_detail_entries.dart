import 'package:design_system/screens/report/report_club_detail_samples.dart';
import 'package:design_system/screens/report/report_club_detail_view.dart';
import 'package:flutter/material.dart';

import '../preview_state.dart';
import '../screen_entry.dart';

/// 클럽 상세 — Figma 02.0.CategoryHome_Report_ClubDetail_{shot · target}_*
const reportClubDetailEntries = <ScreenEntry>[
  ScreenEntry(
    no: '02.0',
    name: '02.0.CategoryHome_Report_ClubDetail',
    menu: 'report',
    screen: 'club_detail',
    view: 'ReportClubDetailView',
    states: [
      'shotHybrid',
      'shotWood',
      'shotIron8',
      'targetDriver',
      'targetHybrid4',
      'targetIron8',
    ],
    figmaNodeIds: {
      'shotHybrid': '37869:27160',
      'shotWood': '37869:27212',
      'shotIron8': '37869:27377',
      'targetDriver': '37869:27264',
      'targetHybrid4': '37869:27302',
      'targetIron8': '37869:27340',
    },
    builder: _clubDetail,
    golden:
        'test/golden/screens/report/report_club_detail_view_golden_test.dart',
    note:
        '탭 · 클럽 = 상태 6개 · [추정] 탭을 바꾸면 같은 클럽, 없으면 가까운 클럽 '
        '(하이브리드 ↔ 하이브리드 4 · 우드 ↔ 드라이버) · '
        '시안 없음: 빈 상태 · 로딩 · 에러 · 모든 기록 보기',
  ),
];

/// 탭을 바꿀 때 갈 상태 — 같은 클럽 시안이 없으면 가까운 클럽
const _otherTab = {
  'shotHybrid': 'targetHybrid4',
  'shotWood': 'targetDriver',
  'shotIron8': 'targetIron8',
  'targetDriver': 'shotWood',
  'targetHybrid4': 'shotHybrid',
  'targetIron8': 'shotIron8',
};

Widget _clubDetail(BuildContext context, String state, PreviewNav nav) {
  final key = ReportClubDetailSamples.stateMap.containsKey(state)
      ? state
      : 'shotHybrid';
  // 같은 화면 안의 변화 — nav.replace 대신 PreviewState 로 값만 바꿈 (스크롤 · 위젯 유지, 실제 앱 Cubit 과 같은 방식)
  return PreviewState<String>(
    initial: key,
    builder: (context, k, update) {
      final data = ReportClubDetailSamples.stateMap[k]!;
      return ReportClubDetailView(
        data: data,
        onBackTap: nav.back,
        onTabTap: (i) {
          if (i != data.selectedTabIndex) update(_otherTab[k]!);
        },
        onAllViewTap: () => nav.go('/report/shot_data_records'),
      );
    },
  );
}
