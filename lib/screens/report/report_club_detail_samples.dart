import 'package:flutter/painting.dart';

import 'contents/report_club_detail_card.dart';
import 'report_club_detail_assets.dart';
import 'report_club_detail_view.dart';

/// 클럽 상세 시안 예시 값 — Figma 02.0.CategoryHome_Report_ClubDetail_{shot · target}_*
class ReportClubDetailSamples {
  ReportClubDetailSamples._();

  static const _tabList = ['샷분포도', '목표적중률'];

  /// 샷분포도 — 시안 3장 같은 값 (ball 프레임 점 좌표를 과녁 비율로 바꿈)
  static const _shot = ReportClubDetailShotData(
    frontBackTitleText: '앞, 뒤 차이',
    frontBackValueText: '5.8m',
    sideTitleText: '좌,우 차이',
    sideValueText: '17.8m',
    areaCenter: Offset(-0.363, -0.095),
    areaRadius: Size(0.38, 0.332),
    pointList: [
      Offset(-0.327, -0.382),
      Offset(-0.417, -0.2),
      Offset(-0.155, -0.164),
      Offset(-0.155, -0.064),
      Offset(-0.454, 0.1),
      Offset(-0.607, 0.1),
      Offset(-0.571, -0.027),
      Offset(-0.309, -0.027),
      Offset(-0.055, 0),
      Offset(-0.218, 0.164),
    ],
  );

  static const _rateList = [
    ReportClubDetailRateData(valueText: '80', unitText: '%'),
    ReportClubDetailRateData(valueText: '5', unitText: '%'),
    ReportClubDetailRateData(valueText: '5', unitText: '%'),
    ReportClubDetailRateData(valueText: '10', unitText: '%'),
  ];

  static const _lane = ReportClubDetailTargetData(
    type: ReportClubDetailTargetType.lane,
    rateList: _rateList,
  );

  static const _circle = ReportClubDetailTargetData(
    type: ReportClubDetailTargetType.circle,
    rateList: _rateList,
  );

  static const _cardTop = [
    ReportClubDetailCardData(titleText: '구질', valueText: '71.2m'),
    ReportClubDetailCardData(titleText: '비거리', valueText: '215.8m'),
    ReportClubDetailCardData(titleText: '캐리', valueText: '71.2m'),
    ReportClubDetailCardData(titleText: '볼스피드', valueText: '29.5m/s'),
    ReportClubDetailCardData(titleText: '발사각', valueText: '25.4°'),
    ReportClubDetailCardData(titleText: '백스핀', valueText: '2331rpm'),
  ];

  static const _cardList = [
    ..._cardTop,
    ReportClubDetailCardData(titleText: '최고 높이', valueText: '13.2m'),
    ReportClubDetailCardData(titleText: '방향각', valueText: '5.4°'),
    ReportClubDetailCardData(titleText: '사이드 스핀', valueText: '1231rpm'),
  ];

  /// 하이브리드 — 아래 줄 데이터 준비중
  static const _cardListPreparing = [
    ..._cardTop,
    ReportClubDetailCardData(
      titleText: '최고 높이',
      valueText: '데이터 준비중',
      isDisabled: true,
    ),
    ReportClubDetailCardData(
      titleText: '방향각',
      valueText: '데이터 준비중',
      isDisabled: true,
    ),
    ReportClubDetailCardData(
      titleText: '사이드 스핀',
      valueText: '데이터 준비중',
      isDisabled: true,
    ),
  ];

  static ReportClubDetailViewData _data({
    required String clubNameText,
    required String clubGradeIcon,
    required String clubImage,
    required int selectedTabIndex,
    ReportClubDetailTargetData? target,
    List<ReportClubDetailCardData> cardList = _cardList,
  }) => ReportClubDetailViewData(
    titleText: '4월 2일',
    clubNameText: clubNameText,
    clubValueText: '275.5m',
    clubGradeIcon: clubGradeIcon,
    clubImage: clubImage,
    tabList: _tabList,
    selectedTabIndex: selectedTabIndex,
    shot: selectedTabIndex == 0 ? _shot : null,
    target: target,
    // 시안(11-18): 제목 옆 개수 없음
    dataTitleText: '나의 샷 데이터',
    cardList: cardList,
    allViewText: '모든 기록 보기',
  );

  /// 37869:27160
  static final shotHybrid = _data(
    clubNameText: '하이브리드',
    clubGradeIcon: ReportClubDetailAssets.gradeA,
    clubImage: ReportClubDetailAssets.clubHybrid,
    selectedTabIndex: 0,
    cardList: _cardListPreparing,
  );

  /// 37869:27212
  static final shotWood = _data(
    clubNameText: '우드',
    clubGradeIcon: ReportClubDetailAssets.gradeB,
    clubImage: ReportClubDetailAssets.clubDriver,
    selectedTabIndex: 0,
  );

  /// 37869:27377
  static final shotIron8 = _data(
    clubNameText: '아이언 8',
    clubGradeIcon: ReportClubDetailAssets.gradeS,
    clubImage: ReportClubDetailAssets.clubIron,
    selectedTabIndex: 0,
  );

  /// 37869:27264
  static final targetDriver = _data(
    clubNameText: '드라이버',
    clubGradeIcon: ReportClubDetailAssets.gradeS,
    clubImage: ReportClubDetailAssets.clubDriver,
    selectedTabIndex: 1,
    target: _lane,
  );

  /// 37869:27302
  static final targetHybrid4 = _data(
    clubNameText: '하이브리드 4',
    clubGradeIcon: ReportClubDetailAssets.gradeC,
    clubImage: ReportClubDetailAssets.clubHybrid,
    selectedTabIndex: 1,
    target: _lane,
  );

  /// 37869:27340
  static final targetIron8 = _data(
    clubNameText: '아이언 8',
    clubGradeIcon: ReportClubDetailAssets.gradeA,
    clubImage: ReportClubDetailAssets.clubIron,
    selectedTabIndex: 1,
    target: _circle,
  );

  /// 상태 이름 → 값 (미리보기 · 골든)
  static final stateMap = <String, ReportClubDetailViewData>{
    'shotHybrid': shotHybrid,
    'shotWood': shotWood,
    'shotIron8': shotIron8,
    'targetDriver': targetDriver,
    'targetHybrid4': targetHybrid4,
    'targetIron8': targetIron8,
  };
}
