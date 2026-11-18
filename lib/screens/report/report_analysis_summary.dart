import 'package:flutter/material.dart';

import '../../components/chips/app_chips.dart';
import '../../components/label/app_label.dart';
import '../../theme/app_tokens.dart';
import 'report_analysis_view.dart';

/// 제목(labelContents) + 배지(사이 8) ↔ 나의 평균 · 동급 평균 (사이 20)
/// Figma graph › title · ScoreDistribution › title
class ReportAnalysisSummary extends StatelessWidget {
  const ReportAnalysisSummary({super.key, required this.data});

  final ReportAnalysisSummaryData data;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppLabel(titleText: data.titleText, hasCount: false),
              if (data.badgeText != null) ...[
                const SizedBox(height: AppSpacing.gapContentsLg),
                AppBadge(color: data.badgeColor, text: data.badgeText!),
              ],
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.gapContainerSm),
        _Average(
          labelText: data.myLabelText,
          valueText: data.myValueText,
          unitText: data.myUnitText,
          color: AppColors.contentsBrand,
        ),
        const SizedBox(width: AppSpacing.gapContainerSm),
        _Average(
          labelText: data.peerLabelText,
          valueText: data.peerValueText,
          unitText: data.peerUnitText,
          color: AppColors.contentsSecondary,
        ),
      ],
    );
  }
}

/// averagContainer — 이름 medium/h7 tertiary → 6 → 값 bold/h1 + 단위 regular/h3 (오른쪽 맞춤)
class _Average extends StatelessWidget {
  const _Average({
    required this.labelText,
    required this.valueText,
    required this.unitText,
    required this.color,
  });

  final String labelText;
  final String valueText;
  final String unitText;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          labelText,
          style: AppTypography.mediumH7.copyWith(
            color: AppColors.contentsTertiary,
          ),
        ),
        const SizedBox(height: AppSpacing.gapContentsMd),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(valueText, style: AppTypography.boldH1.copyWith(color: color)),
            Text(
              unitText,
              style: AppTypography.regularH3.copyWith(color: color),
            ),
          ],
        ),
      ],
    );
  }
}
