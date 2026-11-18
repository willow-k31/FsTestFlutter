import 'package:flutter/material.dart';

import '../../components/chips/app_chips.dart';

import '../../components/navigation/app_bottom_navigation.dart';
import '../../components/tab/app_tab.dart';
import '../../theme/app_tokens.dart';
import '../../view_state.dart';
import 'contents/report_screen_list_item.dart';
import 'report_home_ad.dart';
import 'report_home_analysis.dart';
import 'report_home_my.dart';
import 'report_home_scorecard.dart';

/// 빈 상태(가상 데이터)에서 기록 · 그래프 · 분석 목록을 흐리게 — 시안 opacity 50%
// 토큰 대기: 빈 상태 흐림 50% (투명도 토큰 없음)
const reportHomeEmptyOpacity = 0.5;

/// 나의 핸디 아래 기록 한 칸 (최대 비거리 · 최소 퍼팅수 · 최저 타수)
class ReportHomeStatData {
  const ReportHomeStatData({
    required this.titleText,
    required this.valueText,
    required this.unitText,
  });

  /// '최대 비거리'
  final String titleText;

  /// '239.2' — 빈 상태 '-'
  final String valueText;

  /// 'm' · '타'
  final String unitText;
}

/// 기록분석 정렬 칩 한 개 (AppSort)
class ReportHomeSortData {
  const ReportHomeSortData({required this.text, this.hasArrow = false});

  /// 'Q' · '필터' · '18홀'
  final String text;

  /// 오른쪽 아래 화살표 — 누르면 고르는 시트가 열리는 칩
  final bool hasArrow;
}

/// 기록분석 그래프 꼭짓점 하나 — 순서: 위 → 오른쪽 → 오른쪽 아래 → 왼쪽 아래 → 왼쪽
class ReportHomeRadarData {
  const ReportHomeRadarData({
    required this.labelText,
    this.valueText,
    this.unitText,
    required this.myRatio,
    required this.averageRatio,
  });

  /// '드라이버 거리' · '페어웨이\n안착률' (줄바꿈 포함)
  final String labelText;

  /// 이름 아래 초록 알약 값 '112.7' — null 이면 알약 없음 (빈 상태)
  final String? valueText;

  /// 'm' · '%' · '타'
  final String? unitText;

  /// 나 — 중심 0 ~ 바깥 원 1
  final double myRatio;

  /// 동급 평균 — 중심 0 ~ 바깥 원 1
  final double averageRatio;
}

/// 기록분석 목록 한 줄 (Figma report/analysisItem)
class ReportHomeAnalysisItemData {
  const ReportHomeAnalysisItemData({
    required this.nameText,
    required this.valueText,
    required this.unitText,
    this.badgeText,
    this.badgeColor = AppBadgeColor.s5,
  });

  /// '드라이버 거리'
  final String nameText;

  /// '112.7'
  final String valueText;

  /// 'm'
  final String unitText;

  /// 'Bad' · 'Good' · 'Normal' — null 이면 배지 없음
  final String? badgeText;

  /// 배지 색 — 시안(11-18): Bad S5(badge/t1) · Good brand · Normal grey500(badge/secondary)
  final AppBadgeColor badgeColor;
}

/// 리포트 홈 화면 값 — Figma 02.0.CategoryHome_Report_Screen
class ReportHomeViewData {
  const ReportHomeViewData({
    this.viewState = ViewState.loaded,
    required this.tabList,
    this.selectedTabIndex = 0,
    required this.handicapTitleText,
    required this.productText,
    this.handicapSignText,
    required this.handicapText,
    required this.statList,
    this.characterImage,
    this.adImage,
    this.adCount = 0,
    this.adIndex = 0,
    required this.scorecardTitleText,
    required this.scorecardCountText,
    this.scorecardSubText,
    required this.scorecardList,
    required this.allViewText,
    required this.analysisTitleText,
    this.analysisCountText,
    this.analysisSubText,
    required this.sortList,
    this.selectedSortIndex = 0,
    required this.radarList,
    required this.legendMeText,
    required this.legendAverageText,
    required this.analysisList,
  });

  /// loaded(기본) · empty(기록 부족 — 가상 데이터를 흐리게)
  final ViewState viewState;

  /// 위 탭 — ['스크린', '트레이닝']
  final List<String> tabList;
  final int selectedTabIndex;

  /// '나의 핸디'
  final String handicapTitleText;

  /// 'Friends Screen Q' (누르면 제품 고르기)
  final String productText;

  /// 핸디 앞 부호 '-' — 없으면 null (빈 상태 '0.0')
  final String? handicapSignText;

  /// '7.1' · 빈 상태 '0.0'
  final String handicapText;

  /// 기록 3칸
  final List<ReportHomeStatData> statList;

  /// 캐릭터 이미지 경로 — null 이면 그리지 않음
  final String? characterImage;

  /// 광고 배너 이미지 경로 — null 이면 광고 줄 없음
  final String? adImage;

  /// 광고 장 수 · 지금 장 (0 부터)
  final int adCount;
  final int adIndex;

  /// '스코어카드'
  final String scorecardTitleText;

  /// '3회'
  final String scorecardCountText;

  /// 빈 상태 안내 '아래 데이터는 가상 스코어입니다.' — 없으면 null
  final String? scorecardSubText;

  /// 스코어카드 줄 (report/screenList)
  final List<ReportScreenListItemData> scorecardList;

  /// '전체보기'
  final String allViewText;

  /// '기록분석'
  final String analysisTitleText;

  /// 개수 — 시안(11-18): 기록분석 제목 옆 개수 없음 → null 이면 안 그림
  final String? analysisCountText;

  /// 빈 상태 안내 — 없으면 null
  final String? analysisSubText;

  /// 정렬 칩
  final List<ReportHomeSortData> sortList;
  final int selectedSortIndex;

  /// 그래프 꼭짓점 5개
  final List<ReportHomeRadarData> radarList;

  /// 그래프 범례 '나' · '동급 평균'
  final String legendMeText;
  final String legendAverageText;

  /// 기록분석 목록
  final List<ReportHomeAnalysisItemData> analysisList;

  bool get isEmpty => viewState == ViewState.empty;

  ReportHomeViewData copyWith({int? selectedSortIndex}) => ReportHomeViewData(
    viewState: viewState,
    tabList: tabList,
    selectedTabIndex: selectedTabIndex,
    handicapTitleText: handicapTitleText,
    productText: productText,
    handicapSignText: handicapSignText,
    handicapText: handicapText,
    statList: statList,
    characterImage: characterImage,
    adImage: adImage,
    adCount: adCount,
    adIndex: adIndex,
    scorecardTitleText: scorecardTitleText,
    scorecardCountText: scorecardCountText,
    scorecardSubText: scorecardSubText,
    scorecardList: scorecardList,
    allViewText: allViewText,
    analysisTitleText: analysisTitleText,
    analysisCountText: analysisCountText,
    analysisSubText: analysisSubText,
    sortList: sortList,
    selectedSortIndex: selectedSortIndex ?? this.selectedSortIndex,
    radarList: radarList,
    legendMeText: legendMeText,
    legendAverageText: legendAverageText,
    analysisList: analysisList,
  );
}

/// 리포트 홈 — 위 탭 · 나의 핸디 · 광고 · 스코어카드 · 기록분석 · 아래 내비
class ReportHomeView extends StatelessWidget {
  const ReportHomeView({
    super.key,
    required this.data,
    this.onTabTap,
    this.onHelpTap,
    this.onProductTap,
    this.onAdTap,
    this.onScorecardTap,
    this.onAllViewTap,
    this.onSortTap,
    this.onAnalysisTap,
    this.onNavigationTap,
    this.onQrTap,
  });

  final ReportHomeViewData data;

  /// 위 탭 (스크린 · 트레이닝)
  final ValueChanged<int>? onTabTap;

  /// 나의 핸디 옆 ? — 데이터 집계 안내
  final VoidCallback? onHelpTap;

  /// 'Friends Screen Q ▾' — 제품 고르기
  final VoidCallback? onProductTap;

  /// 광고 배너
  final VoidCallback? onAdTap;

  /// 스코어카드 줄 (순서)
  final ValueChanged<int>? onScorecardTap;

  /// 전체보기
  final VoidCallback? onAllViewTap;

  /// 정렬 칩 (순서)
  final ValueChanged<int>? onSortTap;

  /// 기록분석 목록 줄 (순서)
  final ValueChanged<int>? onAnalysisTap;

  /// 아래 내비 탭
  final ValueChanged<AppBottomNavigationTab>? onNavigationTap;

  /// 아래 내비 QR
  final VoidCallback? onQrTap;

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.paddingOf(context);
    return Material(
      color: AppColors.backgroundPrimary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 상태 바 자리 (기기 상단 inset)
          ColoredBox(
            color: AppColors.surfacePrimary,
            child: SizedBox(height: inset.top),
          ),
          ColoredBox(
            color: AppColors.surfacePrimary,
            child: AppTabCombination(
              tabs: data.tabList,
              selectedIndex: data.selectedTabIndex,
              onChange: onTabTap,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ReportHomeMy(
                    data: data,
                    onHelpTap: onHelpTap,
                    onProductTap: onProductTap,
                  ),
                  if (data.adImage != null) ...[
                    const SizedBox(height: AppSpacing.gapContainerSm),
                    ReportHomeAd(
                      image: data.adImage!,
                      count: data.adCount,
                      index: data.adIndex,
                      onTap: onAdTap,
                    ),
                  ],
                  ReportHomeScorecard(
                    data: data,
                    onScorecardTap: onScorecardTap,
                    onAllViewTap: onAllViewTap,
                  ),
                  ReportHomeAnalysis(
                    data: data,
                    onSortTap: onSortTap,
                    onAnalysisTap: onAnalysisTap,
                  ),
                ],
              ),
            ),
          ),
          AppBottomNavigation(
            selected: AppBottomNavigationTab.report,
            onChange: onNavigationTap,
            onQrTap: onQrTap,
          ),
          ColoredBox(
            color: AppColors.surfacePrimary,
            child: SizedBox(height: inset.bottom),
          ),
        ],
      ),
    );
  }
}
