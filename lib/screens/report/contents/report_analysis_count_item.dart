import 'package:flutter/material.dart';

import '../../../theme/app_tokens.dart';
import '../report_analysis_view.dart';

/// 기록 한 줄 (Figma report/recordCountList) — 점 12 + 10 + 이름 regular/h5 secondary ↔
/// 값 bold/h4 + 단위 regular/h5 (사이 1) primary
class ReportAnalysisCountItem extends StatelessWidget {
  const ReportAnalysisCountItem({super.key, required this.data});

  final ReportAnalysisCountData data;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (data.dotColor != null) ...[
          Container(
            width: AppSize.icon4xs,
            height: AppSize.icon4xs,
            decoration: BoxDecoration(
              color: data.dotColor,
              shape: BoxShape.circle,
              border: data.dotBorderColor == null
                  ? null
                  : Border.all(color: data.dotBorderColor!),
            ),
          ),
          const SizedBox(width: AppSpacing.gapContentsXl),
        ],
        Expanded(
          child: Text(
            data.nameText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.regularH5.copyWith(
              color: AppColors.contentsSecondary,
            ),
          ),
        ),
        Text(
          data.valueText,
          style: AppTypography.boldH4.copyWith(
            color: AppColors.contentsPrimary,
          ),
        ),
        if (data.unitText != null) ...[
          const SizedBox(width: AppSpacing.gapContentsValueText),
          Text(
            data.unitText!,
            style: AppTypography.regularH5.copyWith(
              color: AppColors.contentsPrimary,
            ),
          ),
        ],
      ],
    );
  }
}
