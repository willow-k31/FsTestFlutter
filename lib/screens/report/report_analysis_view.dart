import 'package:flutter/material.dart';

import '../../components/chips/app_chips.dart';
import '../../components/divider/app_divider.dart';
import '../../theme/app_tokens.dart';
import '../../view_state.dart';
import 'report_analysis_app_bar.dart';
import 'report_analysis_detail.dart';
import 'report_analysis_sort_row.dart';
import 'report_analysis_stat_grid.dart';
import 'report_analysis_trend.dart';

/// 정렬 · 필터 칩 하나 (sortCombination › sort)
class ReportAnalysisSortData {
  const ReportAnalysisSortData({
    required this.text,
    this.hasArrow = false,
    this.isSelected = false,
  });

  /// '프렌즈 스크린 Q' · '최근 10회' · '18홀'
  final String text;

  /// 오른쪽 ▾ — 누르면 고르는 시트가 열리는 칩
  final bool hasArrow;

  /// 고른 칩 (검정 바탕)
  final bool isSelected;
}

/// 기록 카드 한 칸 (Figma report/statisticsCard) — 누르면 그 기록 분석으로 바뀜
class ReportAnalysisStatData {
  const ReportAnalysisStatData({
    required this.valueText,
    this.unitText,
    required this.titleText,
  });

  /// '90' · '222.7'
  final String valueText;

  /// '타' · 'm' · '%' — 없으면 null
  final String? unitText;

  /// '타수' · '드라이버 거리'
  final String titleText;
}

/// 제목 + 배지 ↔ 나의 평균 · 동급 평균 (Figma graph › title)
class ReportAnalysisSummaryData {
  const ReportAnalysisSummaryData({
    required this.titleText,
    this.badgeText,
    this.badgeColor = AppBadgeColor.brand,
    required this.myLabelText,
    required this.myValueText,
    required this.myUnitText,
    required this.peerLabelText,
    required this.peerValueText,
    required this.peerUnitText,
  });

  /// '평균 타수' · '드라이버 거리' · '샌드 세이브율'
  final String titleText;

  /// 'Good' · 'Normal' · 'Bad' — null 이면 배지 없음
  final String? badgeText;

  /// Figma badge color — Good brand · Normal grey500 · Bad s5
  final AppBadgeColor badgeColor;

  /// '나의 평균' · '90' · '타'
  final String myLabelText;
  final String myValueText;
  final String myUnitText;

  /// '동급 평균' · '100' · '타'
  final String peerLabelText;
  final String peerValueText;
  final String peerUnitText;
}

/// 추이 그래프 점 하나
class ReportAnalysisPointData {
  const ReportAnalysisPointData({required this.valueText, required this.ratio});

  /// 점 위 숫자 '90'
  final String valueText;

  /// 높이 — 그래프 바닥 0 ~ 맨 위 1
  final double ratio;
}

/// 반원 그래프 조각 하나 (왼쪽 → 오른쪽 순서)
class ReportAnalysisDonutData {
  const ReportAnalysisDonutData({
    required this.labelText,
    required this.ratio,
    required this.color,
    this.labelColor = AppColors.contentsPrimary,
  });

  /// 조각 위 글자 '50%' · '1퍼트' · '3퍼트\n이상'
  final String labelText;

  /// 반원에서 차지하는 몫 (합 1)
  final double ratio;

  /// 조각 색 (AppColors 토큰)
  final Color color;

  /// 글자 색 — 진한 조각 위는 contentsWhite
  final Color labelColor;
}

/// 드라이버 샷 분석 부채꼴
class ReportAnalysisShotData {
  const ReportAnalysisShotData({
    required this.angleText,
    required this.angleUnitText,
    required this.myRatio,
    required this.referenceRatioList,
  });

  /// 나의 발사각 '15.3' · '°'
  final String angleText;
  final String angleUnitText;

  /// 나의 선 — 바닥 0 ~ 부채꼴 끝 1
  final double myRatio;

  /// 점선 (비교 각도) — 바닥 0 ~ 부채꼴 끝 1
  final List<double> referenceRatioList;
}

/// 지도 위 구역 글자 (페어웨이 안착 · 홀컵 적중) — 구역 순서는 그림에 고정
class ReportAnalysisZoneData {
  const ReportAnalysisZoneData({
    required this.nameText,
    required this.valueText,
  });

  /// 'OB' · '벙커' · '10m이내'
  final String nameText;

  /// '10%'
  final String valueText;
}

/// 아래 기록 한 줄 (Figma report/recordCountList)
class ReportAnalysisCountData {
  const ReportAnalysisCountData({
    required this.nameText,
    required this.valueText,
    this.unitText,
    this.dotColor,
    this.dotBorderColor,
  });

  /// '버디 이하' · '나의 발사각'
  final String nameText;

  /// '1' · '66.1'
  final String valueText;

  /// '회' · '%' · 'm/s' — 없으면 null
  final String? unitText;

  /// 왼쪽 점 색 (legendDot) — null 이면 점 없음
  final Color? dotColor;

  /// 점 테두리 1 (안쪽) — 흰 점(파)에만 gray/200
  final Color? dotBorderColor;
}

/// 아래 분석 그림 종류
enum ReportAnalysisDetailType {
  /// 반원 그래프 (스코어 분포 · 퍼트 정확도)
  donut,

  /// 부채꼴 (드라이버 샷 분석)
  shot,

  /// 페어웨이 지도 (안착률 분석)
  fairway,

  /// 그린 지도 (홀컵 적중도)
  green,

  /// 제목 + 평균만 (샌드 세이브율)
  summary,
}

/// 구분선 아래 분석 — 종류마다 쓰는 값만 채움
class ReportAnalysisDetailData {
  const ReportAnalysisDetailData({
    required this.type,
    this.titleText,
    this.dateText,
    this.summary,
    this.donutList = const [],
    this.shot,
    this.zoneList = const [],
    required this.countList,
  });

  final ReportAnalysisDetailType type;

  /// '스코어 분포' (summary 는 [summary] 제목을 씀)
  final String? titleText;

  /// '2024.2.17'
  final String? dateText;

  /// summary 종류 — 제목 · 배지 · 평균
  final ReportAnalysisSummaryData? summary;

  /// donut 종류
  final List<ReportAnalysisDonutData> donutList;

  /// shot 종류
  final ReportAnalysisShotData? shot;

  /// fairway — OB · 벙커 · 러프 · 해저드 / green — 10m · 5m · 3m
  final List<ReportAnalysisZoneData> zoneList;

  /// 아래 기록 줄
  final List<ReportAnalysisCountData> countList;
}

/// 기록 분석 화면 값 — Figma 02.0.CategoryHome_Report_Analysis_*
/// 기록 카드 6칸 중 고른 칸([selectedStatIndex])에 따라 아래 그래프 · 분석이 바뀜
class ReportAnalysisViewData {
  const ReportAnalysisViewData({
    this.viewState = ViewState.loaded,
    required this.titleText,
    required this.sortList,
    required this.statList,
    this.selectedStatIndex = 0,
    required this.trendSummary,
    required this.trendPointList,
    required this.trendAverageRatio,
    required this.detail,
  });

  /// loaded 만 시안 있음 (빈 상태 · 로딩 · 에러 시안 없음)
  final ViewState viewState;

  /// 앱 바 '기록 분석'
  final String titleText;

  /// 정렬 · 필터 칩 (가로 스크롤)
  final List<ReportAnalysisSortData> sortList;

  /// 기록 카드 6칸 (3열)
  final List<ReportAnalysisStatData> statList;
  final int selectedStatIndex;

  /// 그래프 위 제목 · 배지 · 평균
  final ReportAnalysisSummaryData trendSummary;

  /// 추이 그래프 점 (5개는 화면 폭, 더 많으면 가로 스크롤)
  final List<ReportAnalysisPointData> trendPointList;

  /// 점선 (동급 평균) 높이 — 바닥 0 ~ 맨 위 1
  final double trendAverageRatio;

  /// 구분선 아래 분석
  final ReportAnalysisDetailData detail;
}

/// 기록 분석 — 앱 바 · 칩 · 기록 카드 · 추이 그래프 · 구분선 · 분석
class ReportAnalysisView extends StatelessWidget {
  const ReportAnalysisView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onShareTap,
    this.onSortTap,
    this.onStatTap,
  });

  final ReportAnalysisViewData data;

  /// 앱 바 뒤로
  final VoidCallback? onBackTap;

  /// 앱 바 공유
  final VoidCallback? onShareTap;

  /// 칩 순서 — ▾ 칩은 시트(제품 · 횟수 …), 나머지는 거르기
  final ValueChanged<int>? onSortTap;

  /// 기록 카드 순서 — 그 기록 분석으로 바꾸기
  final ValueChanged<int>? onStatTap;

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
          ReportAnalysisAppBar(
            titleText: data.titleText,
            onBackTap: onBackTap,
            onShareTap: onShareTap,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ReportAnalysisSortRow(
                    sortList: data.sortList,
                    onSortTap: onSortTap,
                  ),
                  ReportAnalysisStatGrid(
                    statList: data.statList,
                    selectedIndex: data.selectedStatIndex,
                    onStatTap: onStatTap,
                  ),
                  const SizedBox(height: AppSpacing.gapContainerMd),
                  ReportAnalysisTrend(
                    summary: data.trendSummary,
                    pointList: data.trendPointList,
                    averageRatio: data.trendAverageRatio,
                  ),
                  const SizedBox(height: AppSpacing.gapContainerMd),
                  const AppDivider(type: AppDividerType.thin),
                  const SizedBox(height: AppSpacing.gapContainerMd),
                  ReportAnalysisDetail(detail: data.detail),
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
