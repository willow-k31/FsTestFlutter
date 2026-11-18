import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'report_club_stats_view.dart';

/// 범례 (Figma legend) — '누적 14회 평균' medium/h7 tertiary → 2 → 범례 줄
/// 범례 사이 20, 색 막대 14 × 4 (radius 2) → 8 → 이름 medium/c1 secondary
class ReportClubStatsLegend extends StatelessWidget {
  const ReportClubStatsLegend({
    super.key,
    required this.averageText,
    required this.legendList,
  });

  final String averageText;
  final List<ReportClubStatsLegendData> legendList;

  // 토큰 대기: 범례 색 막대 14 × 4 · radius 2
  static const _swatchWidth = 14.0;
  static const _swatchHeight = 4.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.paddingGlobal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            averageText,
            style: AppTypography.mediumH7.copyWith(
              color: AppColors.contentsTertiary,
            ),
          ),
          const SizedBox(height: AppSpacing.gapContentsXs),
          Row(
            children: [
              for (var i = 0; i < legendList.length; i++) ...[
                if (i > 0) const SizedBox(width: AppSpacing.gapContainerSm),
                _item(legendList[i]),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _item(ReportClubStatsLegendData item) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: _swatchWidth,
          height: _swatchHeight,
          decoration: BoxDecoration(
            color: item.color,
            borderRadius: BorderRadius.circular(_swatchHeight / 2),
          ),
        ),
        const SizedBox(width: AppSpacing.gapContentsLg),
        Text(
          item.text,
          style: AppTypography.mediumC1.copyWith(
            color: AppColors.contentsSecondary,
          ),
        ),
      ],
    );
  }
}
