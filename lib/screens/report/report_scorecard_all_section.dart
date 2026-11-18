import 'package:flutter/material.dart';

import '../../components/container/app_container.dart';
import '../../components/label/app_label.dart';
import '../../components/tab/app_tab.dart';
import '../../theme/app_tokens.dart';
import '../../view_state.dart';
import 'contents/report_screen_list_item.dart';
import 'report_scorecard_list_view.dart';

/// 전체 — containerContentsDefault (구분선 없음 · 아래 40 더함)
/// 칩 줄 → 달별 목록 (빈 상태면 안내 문구)
class ReportScorecardAllSection extends StatelessWidget {
  const ReportScorecardAllSection({
    super.key,
    required this.data,
    this.onSortTap,
    this.onScorecardTap,
  });

  final ReportScorecardListViewData data;
  final ValueChanged<int>? onSortTap;
  final void Function(int monthIndex, int index)? onScorecardTap;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      titleText: data.allTitleText,
      totalCount: data.allCountText,
      hasIcon: false,
      hasSubText: false,
      hasDivider: false,
      // 시안(11-18): 마지막 컨테이너 — 아래 40(screen-bottom)이 컨테이너 안으로
      isLast: true,
      contents: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SortRow(sortList: data.sortList, onSortTap: onSortTap),
          // 시안(11-18): 정렬 칩 → 목록 30 (gap/container/md)
          const SizedBox(height: AppSpacing.gapContainerMd),
          if (data.viewState == ViewState.empty)
            _Empty(text: data.emptyText)
          else
            _MonthList(
              monthList: data.monthList,
              onScorecardTap: onScorecardTap,
            ),
        ],
      ),
    );
  }
}

/// sortCombination — AppSort 칩 (간격 10, 가로 스크롤 · 화면 끝까지 보임)
class _SortRow extends StatelessWidget {
  const _SortRow({required this.sortList, this.onSortTap});

  final List<ReportScorecardSortData> sortList;
  final ValueChanged<int>? onSortTap;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (var i = 0; i < sortList.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.gapContentsSort),
            AppSort(
              state: sortList[i].isSelected
                  ? AppSortState.sel
                  : AppSortState.nor,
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

/// 달별 묶음 — 묶음 사이 20 · labelDate → 12 → 카드 (사이 10)
class _MonthList extends StatelessWidget {
  const _MonthList({required this.monthList, this.onScorecardTap});

  final List<ReportScorecardMonthData> monthList;
  final void Function(int monthIndex, int index)? onScorecardTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var m = 0; m < monthList.length; m++) ...[
          if (m > 0) const SizedBox(height: AppSpacing.gapContainerSm),
          AppLabel(
            type: AppLabelType.date,
            timeZone: monthList[m].monthText,
            // 시안 labelDate 오른쪽 개수는 숨김
            rightText: '',
            unit: '',
          ),
          const SizedBox(height: AppSpacing.gapContents2xl),
          for (var i = 0; i < monthList[m].scorecardList.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.gapContentsCard),
            ReportScreenListItem(
              data: monthList[m].scorecardList[i],
              onTap: onScorecardTap == null
                  ? null
                  : () => onScorecardTap!(m, i),
            ),
          ],
        ],
      ],
    );
  }
}

/// 빈 상태 — 위아래 40 · regular/h5 contents/secondary 가운데
class _Empty extends StatelessWidget {
  const _Empty({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.paddingContainerLg,
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppTypography.regularH5.copyWith(
          color: AppColors.contentsSecondary,
        ),
      ),
    );
  }
}
