import 'package:design_system/screens/report/report_scorecard_share_samples.dart';
import 'package:design_system/screens/report/report_scorecard_share_view.dart';
import 'package:flutter/material.dart';

import '../preview_state.dart';
import '../screen_entry.dart';

/// 리포트 › 스코어카드 공유 — report_entries 에 합칠 한 줄.
/// 기본형 · 편집형은 같은 화면의 토글이라 화면 뷰 하나 · 경로 하나로 합침
/// (#/report/scorecard_share?state=default · team · incomplete · background · layout · layoutTeam)
const reportScorecardShareEntries = <ScreenEntry>[
  ScreenEntry(
    no: '02.0',
    name: '02.0.CategoryHome_Report_Scorecard_share',
    menu: 'report',
    screen: 'scorecard_share',
    view: 'ReportScorecardShareView',
    states: [
      'default',
      'team',
      'incomplete',
      'background',
      'layout',
      'layoutTeam',
    ],
    figmaNodeIds: {
      'default': '37869:28592',
      'team': '37869:28762',
      'incomplete': '37869:28902',
      'background': '37869:29072',
      'layout': '37869:29136',
      'layoutTeam': '37869:29238',
    },
    builder: _share,
    golden:
        'test/golden/screens/report/report_scorecard_share_view_golden_test.dart',
    note:
        '기본형 · 편집형 토글 = 상태 이동 · 레이아웃 · 배경을 누르면 카드가 바뀜 · '
        '이미지 저장 → 토스트 · [추정] 팀 편집형은 레이아웃 탭으로 · '
        '시안 없음: 팀 배경 탭 · 팀 레이아웃 B · D · 카메라 · 앨범 · 공유 시트 · '
        '로딩 · 에러',
  ),
];

/// 상태 → 팀 여부
const _teamStates = {'team', 'layoutTeam'};

Widget _share(BuildContext context, String state, PreviewNav nav) {
  final key = ReportScorecardShareSamples.stateMap.containsKey(state)
      ? state
      : 'default';
  final isTeam = _teamStates.contains(key);
  final initial = ReportScorecardShareSamples.stateMap[key]!;
  final cardMap = isTeam
      ? ReportScorecardShareSamples.teamCardMap
      : ReportScorecardShareSamples.cardMap;

  return PreviewState<ReportScorecardShareViewData>(
    initial: initial,
    builder: (context, data, update) => ReportScorecardShareView(
      data: data,
      onBackTap: nav.back,
      // ── 인터랙션 시작: 기본형 · 편집형 토글 스프링 (motion-spring · 허브 AppToggleContents textSquare) ──
      // 화면을 새로 열지 않고(nav.replace 쓰지 않음) 같은 화면에서 값만 바꿈 → 고른 칸이 스프링으로 미끄러짐
      onModeTap: (mode) {
        if (mode == data.mode) return;
        if (mode == ReportScorecardShareMode.basic) {
          update(_stateOf(isTeam ? 'team' : 'default'));
        } else {
          // 팀 배경 탭 시안이 없어 팀은 레이아웃 탭으로 [추정]
          update(_stateOf(isTeam ? 'layoutTeam' : 'background'));
        }
      },
      // ── 인터랙션 끝: 기본형 · 편집형 토글 스프링 ──
      // 편집 탭(배경 · 레이아웃) — 허브 AppTabCombination 에 정한 모션 없음 → 같은 화면에서 바로 바뀜
      onEditTabTap: (i) {
        if (i == data.editTab.index) return;
        switch (i) {
          case 0:
            isTeam ? nav.noDesign('팀 배경 편집') : update(_stateOf('background'));
          default:
            update(_stateOf(isTeam ? 'layoutTeam' : 'layout'));
        }
      },
      onBackgroundTap: (i) {
        // 0 캐릭터 · 1 코스는 고른 모양만, 2 카메라 · 3 앨범은 시스템 화면
        if (i >= 2) {
          nav.noDesign(data.backgroundList[i].labelText);
        } else {
          update(data.copyWith(selectedBackgroundIndex: i));
        }
      },
      onLayoutTap: (i) {
        final card = cardMap[data.layoutList[i].layout];
        if (card != null) update(data.copyWith(shareCard: card));
      },
      onSaveTap: () => update(
        data.copyWith(toastText: '이미지 저장이 완료되었습니다.', toastId: DateTime.now()),
      ),
      onShareTap: () => nav.noDesign('공유 시트'),
      onToastClose: () => update(data.copyWith(clearToast: true)),
    ),
  );
}

/// 상태 이름 → 시안 값 (같은 화면 안에서 바꿀 때)
ReportScorecardShareViewData _stateOf(String state) =>
    ReportScorecardShareSamples.stateMap[state]!;
