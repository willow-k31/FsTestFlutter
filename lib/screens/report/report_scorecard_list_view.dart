import 'package:flutter/material.dart';

import '../../components/app_bar/app_app_bar.dart';
import '../../theme/app_tokens.dart';
import '../../view_state.dart';
import 'contents/report_scorecard_best_card.dart';
import 'contents/report_screen_list_item.dart';
import 'report_scorecard_ad_banner.dart';
import 'report_scorecard_all_section.dart';
import 'report_scorecard_best_section.dart';

/// 정렬 · 필터 칩 하나 (sortCombination › sort)
class ReportScorecardSortData {
  const ReportScorecardSortData({
    required this.text,
    this.hasArrow = false,
    this.isSelected = false,
  });

  /// '유형' · '제품' · '18홀' · '날짜순'
  final String text;

  /// 오른쪽 ▾ — 누르면 시트가 열리는 칩
  final bool hasArrow;

  /// 고른 칩 (시안에는 고른 칩 없음)
  final bool isSelected;

  ReportScorecardSortData copyWith({bool? isSelected}) =>
      ReportScorecardSortData(
        text: text,
        hasArrow: hasArrow,
        isSelected: isSelected ?? this.isSelected,
      );
}

/// 달별 묶음 — labelDate + report/screenList 목록
class ReportScorecardMonthData {
  const ReportScorecardMonthData({
    required this.monthText,
    required this.scorecardList,
  });

  /// '2023년 12월'
  final String monthText;
  final List<ReportScreenListItemData> scorecardList;
}

/// 02.0.CategoryHome_Report_Scorecard_list 데이터
class ReportScorecardListViewData {
  const ReportScorecardListViewData({
    required this.titleText,
    required this.adImage,
    required this.adCount,
    required this.bestTitleText,
    required this.bestCountText,
    required this.bestList,
    required this.allTitleText,
    required this.allCountText,
    required this.sortList,
    required this.monthList,
    required this.emptyText,
    this.adIndex = 0,
    this.bestSubText,
    this.viewState = ViewState.loaded,
  });

  /// 앱 바 '스코어카드'
  final String titleText;

  /// 광고 배너 이미지 (에셋 경로 — 실제는 서버 이미지)
  final String adImage;

  /// 광고 장 수 (점 개수) · 지금 장 0 부터
  final int adCount;
  final int adIndex;

  /// '베스트 스코어' · '3회'
  final String bestTitleText;
  final String bestCountText;

  /// 제목 아래 회색 안내 — 빈 상태 '아래 데이터는 가상 스코어입니다.' (없으면 null)
  final String? bestSubText;

  /// 베스트 스코어 카드 (가로 스크롤)
  final List<ReportScorecardBestCardData> bestList;

  /// '전체' · '3회'
  final String allTitleText;
  final String allCountText;

  /// 정렬 · 필터 칩 (가로 스크롤)
  final List<ReportScorecardSortData> sortList;

  /// 달별 스코어카드 목록
  final List<ReportScorecardMonthData> monthList;

  /// 빈 상태 '라운드 기록이 없어요.'
  final String emptyText;

  /// loaded · empty (전체 목록 자리만 바뀜)
  final ViewState viewState;

  /// 고른 칩만 바꾼 값 (미리보기 반응용)
  ReportScorecardListViewData copyWith({Set<int>? selectedSortIndexes}) =>
      ReportScorecardListViewData(
        titleText: titleText,
        adImage: adImage,
        adCount: adCount,
        adIndex: adIndex,
        bestTitleText: bestTitleText,
        bestCountText: bestCountText,
        bestSubText: bestSubText,
        bestList: bestList,
        allTitleText: allTitleText,
        allCountText: allCountText,
        sortList: selectedSortIndexes == null
            ? sortList
            : [
                for (var i = 0; i < sortList.length; i++)
                  sortList[i].copyWith(
                    isSelected: selectedSortIndexes.contains(i),
                  ),
              ],
        monthList: monthList,
        emptyText: emptyText,
        viewState: viewState,
      );
}

/// 스코어카드 목록 — Figma 02.0.CategoryHome_Report_Scorecard_list (37869:28288)
class ReportScorecardListView extends StatelessWidget {
  const ReportScorecardListView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onAdTap,
    this.onBestTap,
    this.onSortTap,
    this.onScorecardTap,
  });

  final ReportScorecardListViewData data;
  final VoidCallback? onBackTap;

  /// 광고 배너 — 지금 장 번호
  final ValueChanged<int>? onAdTap;

  /// 베스트 스코어 카드 순서
  final ValueChanged<int>? onBestTap;

  /// 칩 순서 — '유형' · '제품' 은 시트, 나머지는 필터 · 정렬
  final ValueChanged<int>? onSortTap;

  /// (달 순서, 그 달 안 순서)
  final void Function(int monthIndex, int index)? onScorecardTap;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.viewPaddingOf(context);
    return Material(
      color: AppColors.backgroundPrimary,
      child: Column(
        children: [
          SizedBox(height: padding.top),
          AppAppBar(
            state: AppAppBarState.center,
            titleText: data.titleText,
            hasIconRight1st: false,
            hasIconRight2nd: false,
            onIconLeft: onBackTap,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: AppSpacing.gapContainerSm),
                  ReportScorecardAdBanner(
                    image: data.adImage,
                    count: data.adCount,
                    index: data.adIndex,
                    onTap: onAdTap == null
                        ? null
                        : () => onAdTap!(data.adIndex),
                  ),
                  ReportScorecardBestSection(data: data, onBestTap: onBestTap),
                  ReportScorecardAllSection(
                    data: data,
                    onSortTap: onSortTap,
                    onScorecardTap: onScorecardTap,
                  ),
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
