import 'package:flutter/material.dart';

import '../../../components/card/app_card.dart';
import '../../../theme/app_tokens.dart';
import '../report_analysis_view.dart';

/// 기록 카드 한 칸 (Figma report/statisticsCard · state true/false)
/// 값 bold/h4 + 단위 regular/h8 (사이 1) → 4 → 이름 regular/h8, 안쪽 12 · radius/md
/// 고른 칸: action/primary 바탕 + 흰 글자 · 아니면 action/secondary 바탕
class ReportAnalysisStatCard extends StatelessWidget {
  const ReportAnalysisStatCard({
    super.key,
    required this.data,
    this.isSelected = false,
    this.onTap,
  });

  final ReportAnalysisStatData data;
  final bool isSelected;
  final VoidCallback? onTap;

  // 토큰 대기: 기록 카드 최소 높이 78
  static const _minHeight = 78.0;

  @override
  Widget build(BuildContext context) {
    final valueColor = isSelected
        ? AppColors.contentsWhite
        : AppColors.contentsPrimary;
    final titleStyle = AppTypography.regularH8.copyWith(
      color: isSelected ? AppColors.contentsWhite : AppColors.contentsSecondary,
    );
    return Container(
      constraints: const BoxConstraints(minHeight: _minHeight),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.actionPrimary : AppColors.actionSecondary,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      // ── 인터랙션 시작: 카드 리플 (motion-ripple · 허브 AppCardInk) ──
      child: AppCardInk(
        onTap: onTap,
        splashColor: isSelected ? AppRipple.onBrand : AppRipple.onLight,
        padding: const EdgeInsets.all(AppSpacing.paddingCardXs),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  data.valueText,
                  style: AppTypography.boldH4.copyWith(color: valueColor),
                ),
                if (data.unitText != null) ...[
                  const SizedBox(width: AppSpacing.gapContentsValueText),
                  Text(
                    data.unitText!,
                    style: AppTypography.regularH8.copyWith(color: valueColor),
                  ),
                ],
              ],
            ),
            const SizedBox(height: AppSpacing.gapContentsSm),
            // 시안: 긴 이름은 줄바꿈 없이 카드 안쪽 여백까지 씀 (페어웨이 안착률)
            // — 넘친 만큼 양쪽으로 나눠 가운데 맞춤 (한 줄 높이만 차지)
            SizedBox(
              height: titleStyle.fontSize! * titleStyle.height!,
              child: OverflowBox(
                maxWidth: double.infinity,
                child: Text(
                  data.titleText,
                  textAlign: TextAlign.center,
                  softWrap: false,
                  style: titleStyle,
                ),
              ),
            ),
          ],
        ),
      ),
      // ── 인터랙션 끝: 카드 리플 ──
    );
  }
}
