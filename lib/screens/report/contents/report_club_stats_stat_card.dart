import 'package:flutter/material.dart';

import '../../../components/card/app_card.dart';
import '../../../theme/app_tokens.dart';
import '../report_analysis_view.dart';

/// 기록 카드 한 칸 — 4열용 (Figma report/statisticsCard · state true/false)
/// 모양은 기록 분석 카드(ReportAnalysisStatCard)와 같음: 값 bold/h4 + 단위 regular/h8 (사이 1)
/// → 4 → 이름 regular/h8, 안쪽 12 · radius/md, 고른 칸 action/primary + 흰 글자
/// 4열(폭 77.25)에서는 '1022rpm' 이 안쪽 여백 12 를 넘어 씀 (시안도 글자가 여백까지 걸침)
/// → 가로 안쪽 여백 없이 가운데 정렬로 그림
class ReportClubStatsStatCard extends StatelessWidget {
  const ReportClubStatsStatCard({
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
    final titleColor = isSelected
        ? AppColors.contentsWhite
        : AppColors.contentsSecondary;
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
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.paddingCardXs),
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
            Text(
              data.titleText,
              textAlign: TextAlign.center,
              softWrap: false,
              overflow: TextOverflow.visible,
              style: AppTypography.regularH8.copyWith(color: titleColor),
            ),
          ],
        ),
      ),
      // ── 인터랙션 끝: 카드 리플 ──
    );
  }
}
