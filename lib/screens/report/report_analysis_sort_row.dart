import 'package:flutter/material.dart';

import '../../components/tab/app_tab.dart';
import '../../theme/app_tokens.dart';
import 'report_analysis_view.dart';

/// 칩 줄 (Figma tab › sortCombination) — 위아래 20 · 좌우 18, 칩 사이 10, 가로 스크롤
class ReportAnalysisSortRow extends StatelessWidget {
  const ReportAnalysisSortRow({
    super.key,
    required this.sortList,
    this.onSortTap,
  });

  final List<ReportAnalysisSortData> sortList;
  final ValueChanged<int>? onSortTap;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.backgroundPrimary,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingGlobal,
          vertical: AppSpacing.gapContainerSm,
        ),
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
      ),
    );
  }
}
