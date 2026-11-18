import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../components/chips/app_chips.dart';
import '../../../theme/app_tokens.dart';
import '../report_home_assets.dart';
import '../report_home_view.dart';

/// 기록분석 한 줄 (Figma report/analysisItem) — 이름 + 배지(사이 6) ↔ 값 · 단위 · 화살표 16
class ReportHomeAnalysisItem extends StatelessWidget {
  const ReportHomeAnalysisItem({super.key, required this.data, this.onTap});

  final ReportHomeAnalysisItemData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final valueColor = AppColors.contentsPrimary;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    data.nameText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.mediumH7.copyWith(
                      color: AppColors.contentsSecondary,
                    ),
                  ),
                ),
                if (data.badgeText != null) ...[
                  const SizedBox(width: AppSpacing.gapContentsMd),
                  AppBadge(color: data.badgeColor, text: data.badgeText!),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.gapContentsXl),
          Text(
            data.valueText,
            style: AppTypography.boldH4.copyWith(color: valueColor),
          ),
          Text(
            data.unitText,
            style: AppTypography.regularH5.copyWith(color: valueColor),
          ),
          SvgPicture.asset(
            ReportHomeAssets.arrowTitle,
            width: AppSize.icon3xs,
            height: AppSize.icon3xs,
          ),
        ],
      ),
    );
  }
}
