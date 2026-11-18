import 'package:flutter/material.dart';

import '../../components/scorecard/app_scorecard.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_scorecard_share_background_item.dart';
import 'contents/report_scorecard_share_layout_item.dart';
import 'report_scorecard_share_assets.dart';
import 'report_scorecard_share_basic_card.dart';
import 'report_scorecard_share_card.dart';
import 'report_scorecard_share_edit_panel.dart';
import 'report_scorecard_share_style.dart';
import 'report_scorecard_share_view.dart';

/// 스코어카드 공유 시안 예시 값 (Figma 02.0.CategoryHome_Report_Scorecard_share_* · 템플릿 그대로)
class ReportScorecardShareSamples {
  ReportScorecardShareSamples._();

  static const _background = AssetImage(
    ReportScorecardShareAssets.backgroundSample,
  );

  // ── 기본형 카드 ──

  static const _par = ['5', '4', '3', '4', '4', '5', '4', '3', '4'];
  static const _putt = ['0', '1', '1', '2', '2', '1', '1', '1', '1'];
  static const List<AppScoreEntry> _scores = [
    (scoreNum: '3', state: AppScoreState.eagle),
    (scoreNum: '3', state: AppScoreState.birdie),
    (scoreNum: '3', state: AppScoreState.par),
    (scoreNum: '5', state: AppScoreState.bogey),
    (scoreNum: '6', state: AppScoreState.doubleBogey),
    (scoreNum: '5', state: AppScoreState.par),
    (scoreNum: '5', state: AppScoreState.bogey),
    (scoreNum: '3', state: AppScoreState.par),
    (scoreNum: '2', state: AppScoreState.eagle),
  ];
  static const List<AppMatchEntry> _match = [
    (state: AppMatchState.dn, scoreNum: ''),
    (state: AppMatchState.up, scoreNum: ''),
    (state: AppMatchState.as_, scoreNum: ''),
    (state: AppMatchState.scoreAS, scoreNum: '-2'),
    (state: AppMatchState.scoreUP, scoreNum: '-2'),
    (state: AppMatchState.scoreDN, scoreNum: '-2'),
    (state: AppMatchState.dn, scoreNum: ''),
    (state: AppMatchState.dn, scoreNum: ''),
    (state: AppMatchState.dn, scoreNum: ''),
  ];

  static const _out = ['1', '2', '3', '4', '5', '6', '7', '8', '9'];
  static const _in = ['10', '11', '12', '13', '14', '15', '16', '17', '18'];

  static const _strokeHalves = [
    ReportScorecardShareHalfData(
      holeList: _out,
      parList: _par,
      parTotalText: '36',
      scoreList: _scores,
      scoreTotalText: '35',
      puttList: _putt,
      puttTotalText: '10',
    ),
    ReportScorecardShareHalfData(
      holeList: _in,
      parList: _par,
      parTotalText: '36',
      scoreList: _scores,
      scoreTotalText: '35',
      puttList: _putt,
      puttTotalText: '10',
    ),
  ];

  static const _matchHalves = [
    ReportScorecardShareHalfData(
      holeList: _out,
      parList: _par,
      parTotalText: '36',
      matchList: _match,
      matchTotal: (state: AppMatchState.scoreDN, scoreNum: '7DN'),
    ),
    ReportScorecardShareHalfData(
      holeList: _in,
      parList: _par,
      parTotalText: '36',
      matchList: _match,
      matchTotal: (state: AppMatchState.scoreDN, scoreNum: '7DN'),
    ),
  ];

  static const _basic = ReportScorecardShareBasicCardData(
    nameText: '나는쏘니야',
    courseText: '비에이비스타-몬티/벨라',
    scoreText: '99',
    dateText: '2024.07.19',
    halfList: _strokeHalves,
  );

  static const _basicIncomplete = ReportScorecardShareBasicCardData(
    nameText: '나는쏘니야',
    courseText: '비에이비스타-몬티/벨라',
    scoreText: '99',
    dateText: '2024.07.19',
    halfList: _strokeHalves,
    isIncomplete: true,
  );

  static const _basicTeam = ReportScorecardShareBasicCardData(
    nameText: 'Team EPIC',
    courseText: '비에이비스타-몬티/벨라',
    scoreText: '2UP',
    dateText: '2024.07.19',
    halfList: _matchHalves,
  );

  // ── 공유 이미지 카드 (템플릿 Default · Team) ──

  static const _strip = (
    out: ['1', '0', '1', '0', '0', '0', '0', '1', '0'],
    outTotal: '39',
    in_: ['0', '2', '-1', '1', '1', '1', '1', '1', '1'],
    inTotal: '43',
  );
  static const _diff = ['0', '-1', '3', '0', '2', '-1', '1', '-1', '0'];
  static const _diffIn = ['-1', '-1', '3', '0', '2', '-1', '1', '-1', '0'];
  static const _matchText = [
    'DN',
    'UP',
    'AS',
    'DN',
    'UP',
    'AS',
    'DN',
    'UP',
    'AS',
  ];

  static ReportScorecardShareCardData _card(
    ReportScorecardShareLayout layout,
    String score, {
    String name = '3초홍길동',
    List<String> outList = const [],
    String outTotal = '',
    List<String> inList = const [],
    String inTotal = '',
  }) => ReportScorecardShareCardData(
    layout: layout,
    background: _background,
    nameText: name,
    courseText: '비에이비스타-몬티/벨라',
    dateText: '2024.07.19',
    scoreText: score,
    outList: outList,
    outTotalText: outTotal,
    inList: inList,
    inTotalText: inTotal,
  );

  /// 개인 A~F (Default 37869:30235)
  static final cardA = _card(ReportScorecardShareLayout.a, '74');
  static final cardB = _card(
    ReportScorecardShareLayout.b,
    '86',
    outList: _strip.out,
    outTotal: _strip.outTotal,
    inList: _strip.in_,
    inTotal: _strip.inTotal,
  );
  static final cardC = _card(
    ReportScorecardShareLayout.c,
    '76',
    outList: _diff,
    outTotal: '34',
    inList: _diff,
    inTotal: '34',
  );
  static final cardD = _card(
    ReportScorecardShareLayout.d,
    '82',
    outList: _strip.out,
    outTotal: _strip.outTotal,
    inList: _strip.in_,
    inTotal: _strip.inTotal,
  );
  static final cardE = _card(ReportScorecardShareLayout.e, '132 (+60)');
  static final cardF = _card(
    ReportScorecardShareLayout.f,
    '74',
    outList: _diff,
    outTotal: '40',
    inList: _diffIn,
    inTotal: '34',
  );

  /// 팀 A · C · E · F (Team 37869:30527)
  static final teamCardA = _card(
    ReportScorecardShareLayout.a,
    '3UP',
    name: 'Team EPIC',
  );
  static final teamCardC = _card(
    ReportScorecardShareLayout.c,
    '3UP',
    name: 'Team EPIC',
    outList: _matchText,
    outTotal: '7DN',
    inList: _matchText,
    inTotal: '7DN',
  );
  static final teamCardE = _card(
    ReportScorecardShareLayout.e,
    '132 (+60)',
    name: 'Team EPIC',
  );
  static final teamCardF = _card(
    ReportScorecardShareLayout.f,
    '7DN',
    name: 'Team EPIC',
    outList: _matchText,
    outTotal: '3DN',
    inList: _matchText,
    inTotal: '3DN',
  );

  /// 레이아웃별 템플릿 카드 — 미리보기에서 레이아웃을 고르면 이 값으로 바꿈
  static final cardMap = {
    ReportScorecardShareLayout.a: cardA,
    ReportScorecardShareLayout.b: cardB,
    ReportScorecardShareLayout.c: cardC,
    ReportScorecardShareLayout.d: cardD,
    ReportScorecardShareLayout.e: cardE,
    ReportScorecardShareLayout.f: cardF,
  };
  static final teamCardMap = {
    ReportScorecardShareLayout.a: teamCardA,
    ReportScorecardShareLayout.c: teamCardC,
    ReportScorecardShareLayout.e: teamCardE,
    ReportScorecardShareLayout.f: teamCardF,
  };

  // ── 편집형 고르기 ──

  static const _backgroundList = [
    ReportScorecardShareBackgroundData(
      iconAsset: ReportScorecardShareAssets.backgroundCharacter,
      labelText: '캐릭터',
      iconSize: ReportScorecardShareStyle.characterIconSize,
    ),
    ReportScorecardShareBackgroundData(
      iconAsset: ReportScorecardShareAssets.backgroundCourse,
      labelText: '코스',
      iconSize: Size(AppSize.iconMd, AppSize.iconLg),
    ),
    ReportScorecardShareBackgroundData(
      iconAsset: ReportScorecardShareAssets.backgroundCamera,
      labelText: '카메라',
      iconSize: Size.square(ReportScorecardShareStyle.cameraIconSize),
    ),
    ReportScorecardShareBackgroundData(
      iconAsset: ReportScorecardShareAssets.backgroundAlbum,
      labelText: '앨범',
      iconSize: Size.square(AppSize.iconMd),
    ),
  ];

  static const _layoutA = ReportScorecardShareLayoutOptionData(
    layout: ReportScorecardShareLayout.a,
    thumbnail: AssetImage(ReportScorecardShareAssets.layoutA),
  );
  static const _layoutB = ReportScorecardShareLayoutOptionData(
    layout: ReportScorecardShareLayout.b,
    thumbnail: AssetImage(ReportScorecardShareAssets.layoutB),
  );
  static const _layoutC = ReportScorecardShareLayoutOptionData(
    layout: ReportScorecardShareLayout.c,
    thumbnail: AssetImage(ReportScorecardShareAssets.layoutC),
  );
  static const _layoutD = ReportScorecardShareLayoutOptionData(
    layout: ReportScorecardShareLayout.d,
    thumbnail: AssetImage(ReportScorecardShareAssets.layoutD),
  );
  static const _layoutE = ReportScorecardShareLayoutOptionData(
    layout: ReportScorecardShareLayout.e,
    thumbnail: AssetImage(ReportScorecardShareAssets.layoutE),
  );
  static const _layoutF = ReportScorecardShareLayoutOptionData(
    layout: ReportScorecardShareLayout.f,
    thumbnail: AssetImage(ReportScorecardShareAssets.layoutF),
  );

  /// 개인 레이아웃 6 · 팀 레이아웃 4 (팀 B · D 시안 없음)
  static const _layoutList = [
    _layoutA,
    _layoutB,
    _layoutC,
    _layoutD,
    _layoutE,
    _layoutF,
  ];
  static const _teamLayoutList = [_layoutA, _layoutC, _layoutE, _layoutF];

  static ReportScorecardShareViewData _view({
    required ReportScorecardShareMode mode,
    required ReportScorecardShareBasicCardData basicCard,
    required ReportScorecardShareCardData shareCard,
    bool isTeam = false,
    ReportScorecardShareEditTab editTab =
        ReportScorecardShareEditTab.background,
    String? toastText,
  }) => ReportScorecardShareViewData(
    titleText: '스코어카드 공유하기',
    basicText: '기본형',
    editText: '편집형',
    mode: mode,
    basicCard: basicCard,
    shareCard: shareCard,
    editTabList: const ['배경', '레이아웃'],
    editTab: editTab,
    backgroundList: _backgroundList,
    layoutList: isTeam ? _teamLayoutList : _layoutList,
    saveText: '이미지 저장',
    shareText: '공유하기',
    toastText: toastText,
  );

  static const _savedToast = '이미지 저장이 완료되었습니다.';

  /// default — 기본형 · 저장 토스트 (37869:28592)
  static final share = _view(
    mode: ReportScorecardShareMode.basic,
    basicCard: _basic,
    shareCard: cardA,
    toastText: _savedToast,
  );

  /// team — 기본형 팀 매치 (37869:28762)
  static final shareTeam = _view(
    mode: ReportScorecardShareMode.basic,
    basicCard: _basicTeam,
    shareCard: teamCardA,
    isTeam: true,
    toastText: _savedToast,
  );

  /// incomplete — 기본형 미완주, 점수 회색 (37869:28902)
  static final shareIncomplete = _view(
    mode: ReportScorecardShareMode.basic,
    basicCard: _basicIncomplete,
    shareCard: cardA,
    toastText: _savedToast,
  );

  /// background — 편집형 배경 탭 · 캐릭터 · 레이아웃 A (37869:29072)
  static final editBackground = _view(
    mode: ReportScorecardShareMode.edit,
    basicCard: _basic,
    shareCard: cardA,
  );

  /// layout — 편집형 레이아웃 탭 · B (37869:29136)
  static final editLayout = _view(
    mode: ReportScorecardShareMode.edit,
    basicCard: _basic,
    shareCard: cardB,
    editTab: ReportScorecardShareEditTab.layout,
  );

  /// layoutTeam — 편집형 레이아웃 탭 · 팀 A '2UP' (37869:29238)
  static final editLayoutTeam = _view(
    mode: ReportScorecardShareMode.edit,
    basicCard: _basicTeam,
    shareCard: _card(ReportScorecardShareLayout.a, '2UP', name: 'Team EPIC'),
    isTeam: true,
    editTab: ReportScorecardShareEditTab.layout,
  );

  /// 상태 이름 → 데이터 (미리보기 · 골든 공용)
  static final stateMap = {
    'default': share,
    'team': shareTeam,
    'incomplete': shareIncomplete,
    'background': editBackground,
    'layout': editLayout,
    'layoutTeam': editLayoutTeam,
  };
}
