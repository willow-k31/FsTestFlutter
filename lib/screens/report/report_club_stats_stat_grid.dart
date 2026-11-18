import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'contents/report_club_stats_stat_card.dart';
import 'report_analysis_view.dart';

/// 기록 카드 4열 (Figma Container — report/statisticsCard 8개)
/// 좌우 18, 카드 사이 가로 · 세로 10. 카드는 4열용 ReportClubStatsStatCard
class ReportClubStatsStatGrid extends StatelessWidget {
  const ReportClubStatsStatGrid({
    super.key,
    required this.statList,
    required this.selectedIndex,
    this.onStatTap,
  });

  final List<ReportAnalysisStatData> statList;
  final int selectedIndex;
  final ValueChanged<int>? onStatTap;

  static const _columnCount = 4;

  @override
  Widget build(BuildContext context) {
    final rowCount = (statList.length / _columnCount).ceil();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.paddingGlobal),
      child: Column(
        children: [
          for (var r = 0; r < rowCount; r++) ...[
            if (r > 0) const SizedBox(height: AppSpacing.gapContentsCard),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var c = 0; c < _columnCount; c++) ...[
                    if (c > 0)
                      const SizedBox(width: AppSpacing.gapContentsCard),
                    Expanded(child: _cell(r * _columnCount + c)),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _cell(int i) {
    if (i >= statList.length) return const SizedBox.shrink();
    return ReportClubStatsStatCard(
      data: statList[i],
      isSelected: i == selectedIndex,
      onTap: onStatTap == null ? null : () => onStatTap!(i),
    );
  }
}
