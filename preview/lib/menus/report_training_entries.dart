import 'package:design_system/components/navigation/app_bottom_navigation.dart';
import 'package:design_system/screens/report/report_training_samples.dart';
import 'package:design_system/screens/report/report_training_view.dart';
import 'package:flutter/material.dart';

import '../screen_entry.dart';

/// 리포트 트레이닝 — Figma 02.0.CategoryHome_Report_Training
const reportTrainingEntries = <ScreenEntry>[
  ScreenEntry(
    no: '02.0',
    name: '02.0.CategoryHome_Report_Training',
    menu: 'report',
    screen: 'training',
    view: 'ReportTrainingView',
    states: ['default', 'empty'],
    figmaNodeIds: {'default': '37869:29772', 'empty': '37869:29814'},
    builder: _training,
    golden: 'test/golden/screens/report/report_training_view_golden_test.dart',
    note: '시안 없음: 로딩 · 에러 · 스윙영상 상세 · 클럽 측정 상세 · 클럽 측정 전체보기',
  ),
];

Widget _training(BuildContext context, String state, PreviewNav nav) {
  final data = state == 'empty'
      ? ReportTrainingSamples.empty
      : ReportTrainingSamples.training;
  return ReportTrainingView(
    data: data,
    onTabTap: (i) {
      if (i != data.selectedTabIndex) nav.replace('/report/report_home');
    },
    onAdTap: () => nav.noDesign('광고'),
    onSwingTap: (_) => nav.noDesign('스윙영상 상세'),
    onClubTap: (_) => nav.go('/report/club_detail'),
    onAllViewTap: () => nav.go('/report/club_record'),
    onNavigationTap: (tab) {
      if (tab != AppBottomNavigationTab.report) nav.noDesign(tab.name);
    },
    onQrTap: () => nav.noDesign('QR'),
  );
}
