import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import '../../view_state.dart';
import 'report_analysis_sort_row.dart';
import 'report_analysis_view.dart';
import 'report_club_stats_chart.dart';
import 'report_club_stats_empty_info.dart';
import 'report_club_stats_header.dart';
import 'report_club_stats_legend.dart';
import 'report_club_stats_stat_grid.dart';

/// 범례 한 칸 (Figma Legend Item) — 색 막대 14 × 4 + 이름
class ReportClubStatsLegendData {
  const ReportClubStatsLegendData({required this.text, required this.color});

  /// '비거리' · '왼쪽' · '타겟안착률'
  final String text;

  /// 막대 색 (AppColors 토큰)
  final Color color;
}

/// 꺾은선(타겟안착률) 점 하나 (Figma graphState)
class ReportClubStatsPointData {
  const ReportClubStatsPointData({
    required this.valueText,
    required this.ratio,
    this.badgeText,
    this.isHighlighted = false,
  });

  /// 점 위 숫자 '30%'
  final String valueText;

  /// 높이 — 0% 선(점선) 0 ~ 맨 위 1
  final double ratio;

  /// 숫자 위 배지 '최고' · '최소' — null 이면 배지 없음
  final String? badgeText;

  /// 강조 (최고) — 배지 brand · 숫자 brand. 아니면 배지 grey500 · 숫자 primary
  final bool isHighlighted;
}

/// 막대 하나 (Figma Graph Bar › Rectangle) + 위 숫자 · 아래 날짜
class ReportClubStatsBarData {
  const ReportClubStatsBarData({
    required this.valueText,
    required this.ratio,
    required this.dateText,
    this.badgeText,
    this.isHighlighted = false,
    this.color = AppColors.contentsBrandDisabled,
  });

  /// 막대 위 숫자 '216.1m'
  final String valueText;

  /// 높이 — 바닥 0 ~ 가장 큰 막대 1
  final double ratio;

  /// 막대 아래 날짜 '12.1'
  final String dateText;

  /// 숫자 위 배지 '최고' · '최소' — null 이면 배지 없음
  final String? badgeText;

  /// 강조 (최고) — 배지 brand · 숫자 brand. 아니면 배지 grey500 · 숫자 primary
  final bool isHighlighted;

  /// 막대 색 — 기본 brand-disabled, 오른쪽 · 하향 · 감소는 score/birdie
  final Color color;
}

/// 클럽 측정 › 클럽별 통계 화면 값 — Figma 02.0.CategoryHome_Report_Club_stats_*
/// 기록 카드 8칸 중 고른 칸([selectedStatIndex])에 따라 범례 · 그래프 값이 바뀜
class ReportClubStatsViewData {
  const ReportClubStatsViewData({
    this.viewState = ViewState.loaded,
    required this.titleText,
    required this.tabList,
    this.selectedTabIndex = 1,
    this.emptyTitleText,
    this.emptyText,
    required this.sortList,
    required this.statList,
    this.selectedStatIndex = 0,
    required this.averageText,
    required this.legendList,
    required this.pointList,
    this.previousPointRatio,
    required this.barList,
  });

  /// loaded · empty (empty 는 안내 문구 + 아래 예시 데이터 흐리게)
  final ViewState viewState;

  /// 앱 바 '클럽 측정'
  final String titleText;

  /// 위 탭 '기록' · '클럽별 통계'
  final List<String> tabList;
  final int selectedTabIndex;

  /// empty — '클럽 측정을 하면\n자세한 샷 정보를 확인할 수 있어요.'
  final String? emptyTitleText;

  /// empty — '아래 데이터는 가상 스코어입니다.' (null 이면 없음)
  final String? emptyText;

  /// 정렬 · 필터 칩 (가로 스크롤)
  final List<ReportAnalysisSortData> sortList;

  /// 기록 카드 8칸 (4열)
  final List<ReportAnalysisStatData> statList;
  final int selectedStatIndex;

  /// 범례 위 '누적 14회 평균'
  final String averageText;

  /// 범례 (막대 색 · 꺾은선 색)
  final List<ReportClubStatsLegendData> legendList;

  /// 꺾은선 점 (왼쪽부터, 막대와 같은 순서)
  final List<ReportClubStatsPointData> pointList;

  /// 첫 점 왼쪽(화면 밖) 이전 기록 높이 — 선이 화면 끝에서 이어져 들어옴. null 이면 없음
  final double? previousPointRatio;

  /// 막대 (왼쪽부터)
  final List<ReportClubStatsBarData> barList;
}

/// 클럽 측정 › 클럽별 통계 — 앱 바 · 탭 · (빈 상태 안내) · 칩 · 기록 카드 · 범례 · 그래프
class ReportClubStatsView extends StatelessWidget {
  const ReportClubStatsView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onTabTap,
    this.onSortTap,
    this.onStatTap,
  });

  final ReportClubStatsViewData data;

  /// 앱 바 뒤로
  final VoidCallback? onBackTap;

  /// 위 탭 순서 — 0 기록 · 1 클럽별 통계
  final ValueChanged<int>? onTabTap;

  /// 칩 순서 — ▾ 칩은 시트(클럽 · 횟수 …), 나머지는 거르기
  final ValueChanged<int>? onSortTap;

  /// 기록 카드 순서 — 그 기록 그래프로 바꾸기
  final ValueChanged<int>? onStatTap;

  // 토큰 대기: 빈 상태 예시 데이터 흐림 50% (Figma con opacity 0.5)
  static const _emptyOpacity = 0.5;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.viewPaddingOf(context);
    final isEmpty = data.viewState == ViewState.empty;
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ReportClubStatsStatGrid(
          statList: data.statList,
          selectedIndex: data.selectedStatIndex,
          onStatTap: isEmpty ? null : onStatTap,
        ),
        const SizedBox(height: AppSpacing.gapContainerMd),
        ReportClubStatsLegend(
          averageText: data.averageText,
          legendList: data.legendList,
        ),
        const SizedBox(height: AppSpacing.gapContainerSm),
        ReportClubStatsChart(
          pointList: data.pointList,
          previousPointRatio: data.previousPointRatio,
          barList: data.barList,
        ),
      ],
    );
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
          ReportClubStatsHeader(
            titleText: data.titleText,
            tabList: data.tabList,
            selectedTabIndex: data.selectedTabIndex,
            onBackTap: onBackTap,
            onTabTap: onTabTap,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (isEmpty && data.emptyTitleText != null)
                    ReportClubStatsEmptyInfo(
                      titleText: data.emptyTitleText!,
                      text: data.emptyText,
                    ),
                  // 시안(11-18): 빈 상태 칩 줄도 흐리게 (sortCombination opacity 50%)
                  Opacity(
                    opacity: isEmpty ? _emptyOpacity : 1,
                    child: ReportAnalysisSortRow(
                      sortList: data.sortList,
                      onSortTap: onSortTap,
                    ),
                  ),
                  if (isEmpty)
                    Opacity(opacity: _emptyOpacity, child: body)
                  else
                    body,
                  SizedBox(
                    height: AppSpacing.paddingScreenBottom + padding.bottom,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
