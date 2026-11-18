import 'package:flutter/material.dart';

import '../../components/app_bar/app_app_bar.dart';
import '../../components/divider/app_divider.dart';
import '../../components/tab/app_tab.dart';
import '../../theme/app_tokens.dart';
import '../../view_state.dart';
import 'contents/report_club_detail_card.dart';
import 'report_club_detail_club.dart';
import 'report_club_detail_data.dart';
import 'report_club_detail_shot.dart';
import 'report_club_detail_target.dart';

/// 샷분포도 (Figma graphContainer › bgPosition · ball)
/// 위치 값은 과녁 가운데 0 기준 비율 — 가로 왼쪽 −1 ~ 오른쪽 1 · 세로 위 −1 ~ 아래 1 (과녁 반지름 = 1)
class ReportClubDetailShotData {
  const ReportClubDetailShotData({
    required this.frontBackTitleText,
    required this.frontBackValueText,
    required this.sideTitleText,
    required this.sideValueText,
    required this.areaCenter,
    required this.areaRadius,
    required this.pointList,
  });

  /// 왼쪽 위 '앞, 뒤 차이' · '5.8m'
  final String frontBackTitleText;
  final String frontBackValueText;

  /// 오른쪽 위 '좌,우 차이' · '17.8m'
  final String sideTitleText;
  final String sideValueText;

  /// 초록 타원(샷이 모인 범위) 가운데 · 가로 · 세로 반지름 (비율)
  final Offset areaCenter;
  final Size areaRadius;

  /// 샷 점 위치 (비율)
  final List<Offset> pointList;
}

/// 목표적중률 그림 모양
enum ReportClubDetailTargetType {
  /// U 자 길 (드라이버 · 하이브리드 4 — 페어웨이 방향)
  lane,

  /// 동그라미 과녁 (아이언 8 — 그린 방향)
  circle,
}

/// 목표적중률 숫자 하나 '80' + '%'
class ReportClubDetailRateData {
  const ReportClubDetailRateData({
    required this.valueText,
    required this.unitText,
  });

  final String valueText;
  final String unitText;
}

/// 목표적중률 (Figma graphContainer › bgPosition · 80% …)
class ReportClubDetailTargetData {
  const ReportClubDetailTargetData({
    required this.type,
    required this.rateList,
  });

  final ReportClubDetailTargetType type;

  /// 4개 — 가운데(초록) · 안쪽 흰 띠 · 바깥 회색 띠 · 밖 순서
  final List<ReportClubDetailRateData> rateList;
}

/// 클럽 상세 화면 값 — Figma 02.0.CategoryHome_Report_ClubDetail_{shot · target}_*
/// 탭(샷분포도 · 목표적중률)에 따라 위 그림만 바뀌고, 아래 나의 샷 데이터는 같음
class ReportClubDetailViewData {
  const ReportClubDetailViewData({
    this.viewState = ViewState.loaded,
    required this.titleText,
    required this.clubNameText,
    required this.clubValueText,
    this.clubGradeIcon,
    this.clubImage,
    required this.tabList,
    this.selectedTabIndex = 0,
    this.shot,
    this.target,
    required this.dataTitleText,
    this.dataCountText,
    required this.cardList,
    required this.allViewText,
  });

  /// loaded 만 시안 있음 (빈 상태 · 로딩 · 에러 시안 없음)
  final ViewState viewState;

  /// 앱 바 날짜 '4월 2일'
  final String titleText;

  /// '하이브리드' · '아이언 8'
  final String clubNameText;

  /// '275.5m'
  final String clubValueText;

  /// 클럽 등급 아이콘 경로 (scorecard/flGrade) — null 이면 없음
  final String? clubGradeIcon;

  /// 클럽 이미지 경로 (110 × 100, 바닥 반사 포함 한 장) — null 이면 그리지 않음
  /// 시안(11-18): 클럽마다 이미지 다름 (driver · hybrid · iron, 우드는 driver 이미지)
  final String? clubImage;

  /// 탭 — ['샷분포도', '목표적중률']
  final List<String> tabList;

  /// 0 샷분포도 ([shot]) · 1 목표적중률 ([target])
  final int selectedTabIndex;

  /// 샷분포도 — selectedTabIndex 0 일 때 그림
  final ReportClubDetailShotData? shot;

  /// 목표적중률 — selectedTabIndex 1 일 때 그림
  final ReportClubDetailTargetData? target;

  /// '나의 샷 데이터' · 개수 — 시안(11-18): 개수 없음 (null)
  final String dataTitleText;
  final String? dataCountText;

  /// 샷 데이터 칸 (3열) — 구질 · 비거리 · 캐리 · 볼스피드 …
  final List<ReportClubDetailCardData> cardList;

  /// '모든 기록 보기'
  final String allViewText;
}

/// 클럽 상세 — 앱 바(날짜) · 클럽 정보 · 탭 · 샷분포도 / 목표적중률 · space · 나의 샷 데이터
class ReportClubDetailView extends StatelessWidget {
  const ReportClubDetailView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onTabTap,
    this.onAllViewTap,
  });

  final ReportClubDetailViewData data;

  /// 앱 바 뒤로
  final VoidCallback? onBackTap;

  /// 탭 순서 (0 샷분포도 · 1 목표적중률)
  final ValueChanged<int>? onTabTap;

  /// 모든 기록 보기
  final VoidCallback? onAllViewTap;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.viewPaddingOf(context);
    return Material(
      color: AppColors.backgroundPrimary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 상태 바 자리 (기기 상단 inset)
          ColoredBox(
            color: AppColors.surfacePrimary,
            child: SizedBox(height: padding.top),
          ),
          // 시안(11-18): header(앱 바 + clubInfo) 배경 background/secondary — 상태 바만 흰색
          ColoredBox(
            color: AppColors.backgroundSecondary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppAppBar(
                  state: AppAppBarState.center,
                  theme: AppAppBarTheme.transparentLight,
                  titleText: data.titleText,
                  hasIconRight1st: false,
                  hasIconRight2nd: false,
                  onIconLeft: onBackTap,
                ),
                ReportClubDetailClub(data: data),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ColoredBox(
                    color: AppColors.surfacePrimary,
                    child: AppTabCombination(
                      tabs: data.tabList,
                      selectedIndex: data.selectedTabIndex,
                      onChange: onTabTap,
                    ),
                  ),
                  if (data.selectedTabIndex == 0 && data.shot != null)
                    ReportClubDetailShot(data: data.shot!)
                  else if (data.target != null)
                    ReportClubDetailTarget(data: data.target!),
                  const AppSpace(),
                  ReportClubDetailData(data: data, onAllViewTap: onAllViewTap),
                  SizedBox(height: padding.bottom),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
