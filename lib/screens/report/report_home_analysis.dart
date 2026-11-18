import 'package:flutter/material.dart';

import '../../components/container/app_container.dart';
import '../../components/tab/app_tab.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_home_analysis_item.dart';
import 'report_home_radar.dart';
import 'report_home_view.dart';

/// 기록분석 (Figma containerContentsDefault · 마지막 컨테이너, 구분선 없음)
/// 정렬 칩 → 30 → 그래프 → 30 → 분석 목록
class ReportHomeAnalysis extends StatelessWidget {
  const ReportHomeAnalysis({
    super.key,
    required this.data,
    this.onSortTap,
    this.onAnalysisTap,
  });

  final ReportHomeViewData data;
  final ValueChanged<int>? onSortTap;
  final ValueChanged<int>? onAnalysisTap;

  @override
  Widget build(BuildContext context) {
    final dim = data.isEmpty ? reportHomeEmptyOpacity : 1.0;
    return AppContainer(
      titleText: data.analysisTitleText,
      totalCount: data.analysisCountText,
      hasSubText: data.analysisSubText != null,
      subText: data.analysisSubText,
      hasIcon: false,
      hasDivider: false,
      isLast: true,
      contents: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SortRow(
            sortList: data.sortList,
            selectedIndex: data.selectedSortIndex,
            onSortTap: onSortTap,
          ),
          const SizedBox(height: AppSpacing.gapContainerMd),
          Opacity(
            opacity: dim,
            child: ReportHomeRadar(
              radarList: data.radarList,
              legendMeText: data.legendMeText,
              legendAverageText: data.legendAverageText,
            ),
          ),
          const SizedBox(height: AppSpacing.gapContainerMd),
          Opacity(
            opacity: dim,
            child: _AnalysisList(
              itemList: data.analysisList,
              onAnalysisTap: onAnalysisTap,
            ),
          ),
        ],
      ),
    );
  }
}

/// sortCombination — AppSort 칩 (사이 10, 가로 스크롤 · 화면 오른쪽 끝까지 보임)
class _SortRow extends StatelessWidget {
  const _SortRow({
    required this.sortList,
    required this.selectedIndex,
    this.onSortTap,
  });

  final List<ReportHomeSortData> sortList;
  final int selectedIndex;
  final ValueChanged<int>? onSortTap;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      // 시안: 칩 줄이 컨테이너 좌우 18 밖(화면 끝)까지 이어짐
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (var i = 0; i < sortList.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.gapContentsSort),
            AppSort(
              state: i == selectedIndex ? AppSortState.sel : AppSortState.nor,
              textSort: sortList[i].text,
              hasIcon: false,
              hasArrow: sortList[i].hasArrow,
              onTap: onSortTap == null ? null : () => onSortTap!(i),
            ),
          ],
        ],
      ),
    );
  }
}

/// list — surface/secondary · radius/md · 안쪽 24 · 줄 사이 20
class _AnalysisList extends StatelessWidget {
  const _AnalysisList({required this.itemList, this.onAnalysisTap});

  final List<ReportHomeAnalysisItemData> itemList;
  final ValueChanged<int>? onAnalysisTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.paddingContents3xl),
      decoration: BoxDecoration(
        color: AppColors.surfaceSecondary,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < itemList.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.gapContainerSm),
            ReportHomeAnalysisItem(
              data: itemList[i],
              onTap: onAnalysisTap == null ? null : () => onAnalysisTap!(i),
            ),
          ],
        ],
      ),
    );
  }
}
