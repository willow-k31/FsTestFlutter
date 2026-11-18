import 'package:design_system/screens/report/report_scorecard_detail_samples.dart';
import 'package:design_system/screens/report/report_scorecard_detail_view.dart';
import 'package:design_system/components/container/app_container.dart';
import 'package:flutter/material.dart';

import '../preview_state.dart';
import '../screen_entry.dart';

/// 리포트 › 스코어카드 상세 — report_entries 에 합칠 한 줄
const reportScorecardDetailEntries = <ScreenEntry>[
  ScreenEntry(
    no: '02.0',
    name: '02.0.CategoryHome_Report_Scorecard_Detail',
    menu: 'report',
    screen: 'scorecard_detail',
    view: 'ReportScorecardDetailView',
    states: ['stroke18H', 'team', 'stroke9H'],
    figmaNodeIds: {
      'stroke18H': '37869:29855',
      'team': '37869:29993',
      'stroke9H': '37869:30114',
    },
    builder: _detail,
    golden:
        'test/golden/screens/report/report_scorecard_detail_view_golden_test.dart',
    note:
        '공유 → 스코어카드 공유 · 펼침 · 팀원 칩은 화면 안에서만 바뀜 · '
        'OUT · IN 은 눌러서 전환(모션만) · 시안 없음: 로딩 · 에러 · 빈 상태 · 스윙영상 · OUT/IN 내용 · 홀 넘김 · 랭킹 새로고침',
  ),
];

Widget _detail(BuildContext context, String state, PreviewNav nav) {
  final data = switch (state) {
    'team' => ReportScorecardDetailSamples.team,
    'stroke9H' => ReportScorecardDetailSamples.stroke9H,
    _ => ReportScorecardDetailSamples.stroke18H,
  };
  // ── 인터랙션 시작: 토글 고른 칸 스프링 (motion-spring · 홀 공략 기록 OUT · IN) ──
  return PreviewState<AppContainerToggleState>(
    initial: data.holeSide,
    builder: (context, side, update) => ReportScorecardDetailView(
      data: data.copyWith(holeSide: side),
      onBackTap: nav.back,
      onShareTap: () => nav.go('/report/scorecard_share'),
      onRankingRefreshTap: () => nav.noDesign('랭킹 새로고침'),
      onSwingTap: (_) => nav.noDesign('스윙영상'),
      // 누르면 고른 칸이 스프링으로 미끄러짐 (홀 지도 · 기록 내용은 시안 없음 — 그대로)
      onHoleSideChange: update,
      onHolePrevTap: () => nav.noDesign('이전 홀'),
      onHoleNextTap: () => nav.noDesign('다음 홀'),
    ),
  );
  // ── 인터랙션 끝: 토글 고른 칸 스프링 ──
}
