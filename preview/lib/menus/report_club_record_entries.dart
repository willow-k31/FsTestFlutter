import 'package:design_system/screens/report/report_club_record_samples.dart';
import 'package:design_system/screens/report/report_club_record_view.dart';
import 'package:flutter/material.dart';

import '../screen_entry.dart';

/// 클럽 측정 기록 — Figma 02.0.CategoryHome_Report_Club_record
const reportClubRecordEntries = <ScreenEntry>[
  ScreenEntry(
    no: '02.0',
    name: '02.0.CategoryHome_Report_Club_record',
    menu: 'report',
    screen: 'club_record',
    view: 'ReportClubRecordView',
    states: ['default', 'empty'],
    figmaNodeIds: {'default': '37869:25597', 'empty': '37869:25619'},
    builder: _clubRecord,
    golden:
        'test/golden/screens/report/report_club_record_view_golden_test.dart',
    note:
        '탭 클럽별 통계 → /report/club_stats · '
        '[추정] 줄 → 샷 데이터 내기록(/report/shot_data_records) · '
        '시안 없음: 로딩 · 에러',
  ),
];

Widget _clubRecord(BuildContext context, String state, PreviewNav nav) {
  final data = state == 'empty'
      ? ReportClubRecordSamples.empty
      : ReportClubRecordSamples.record;
  return ReportClubRecordView(
    data: data,
    onBackTap: nav.back,
    onTabTap: (i) {
      if (i != data.selectedTabIndex) nav.replace('/report/club_stats');
    },
    // 측정 줄 → 클럽 상세 (상세의 '모든 기록 보기' → 샷 데이터)
    onRecordTap: (_, _) => nav.go('/report/club_detail'),
  );
}
