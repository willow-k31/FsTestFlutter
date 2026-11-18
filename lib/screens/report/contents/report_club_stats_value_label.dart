import 'package:flutter/material.dart';

import '../../../components/chips/app_chips.dart';
import '../../../theme/app_tokens.dart';

/// 그래프 숫자 (Figma Graph Details) — (배지 → 2 →) 숫자 medium/c1
/// 강조(최고): 배지 brand · 숫자 contents/brand, 아니면 배지 grey500 · 숫자 primary
class ReportClubStatsValueLabel extends StatelessWidget {
  const ReportClubStatsValueLabel({
    super.key,
    required this.valueText,
    this.badgeText,
    this.isHighlighted = false,
  });

  final String valueText;
  final String? badgeText;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (badgeText != null) ...[
          AppBadge(
            color: isHighlighted ? AppBadgeColor.brand : AppBadgeColor.grey500,
            text: badgeText!,
          ),
          const SizedBox(height: AppSpacing.gapContentsXs),
        ],
        Text(
          valueText,
          textAlign: TextAlign.center,
          softWrap: false,
          style: AppTypography.mediumC1.copyWith(
            color: isHighlighted
                ? AppColors.contentsBrand
                : AppColors.contentsPrimary,
          ),
        ),
      ],
    );
  }
}
