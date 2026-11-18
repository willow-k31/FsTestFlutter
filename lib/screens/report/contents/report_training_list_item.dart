import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../components/card/app_card.dart';
import '../../../theme/app_tokens.dart';

/// 클럽 측정 한 줄 (Figma report/trainingList)
class ReportTrainingListItemData {
  const ReportTrainingListItemData({
    required this.dateText,
    required this.averageText,
    required this.clubText,
    required this.valueText,
    this.gradeIcon,
  });

  /// '12월 10일'
  final String dateText;

  /// '5구 평균'
  final String averageText;

  /// '6번 아이언'
  final String clubText;

  /// '130.5m'
  final String valueText;

  /// 등급 아이콘 경로 (scorecard/flGrade size=Md) — null 이면 없음
  final String? gradeIcon;
}

/// report/trainingList — surface/secondary · radius/md · 위 16 아래 14 좌우 18 · 줄 사이 10
class ReportTrainingListItem extends StatelessWidget {
  const ReportTrainingListItem({super.key, required this.data, this.onTap});

  final ReportTrainingListItemData data;
  final VoidCallback? onTap;

  // 토큰 대기: 최소 높이 88 (report/trainingList min-h)
  static const _minHeight = 88.0;

  @override
  Widget build(BuildContext context) {
    final metaStyle = AppTypography.mediumH7.copyWith(
      color: AppColors.contentsSecondary,
    );
    return Container(
      constraints: const BoxConstraints(minHeight: _minHeight),
      decoration: BoxDecoration(
        color: AppColors.surfaceSecondary,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      // ── 인터랙션 시작: 카드 리플 (motion-ripple · 허브 AppCardInk) ──
      child: AppCardInk(
        onTap: onTap,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.paddingGlobal,
          AppSpacing.paddingCardMd,
          AppSpacing.paddingGlobal,
          AppSpacing.paddingCardSm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Date and Average Container — 날짜 · 평균 (사이 10)
            Row(
              children: [
                Expanded(child: Text(data.dateText, style: metaStyle)),
                const SizedBox(width: AppSpacing.gapContentsXl),
                Text(
                  data.averageText,
                  textAlign: TextAlign.right,
                  style: metaStyle,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gapContentsXl),
            // Description Container — 클럽 · 값 + 등급 (아래 맞춤, 사이 10)
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    data.clubText,
                    style: AppTypography.boldH4.copyWith(
                      color: AppColors.contentsPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.gapContentsXl),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      data.valueText,
                      textAlign: TextAlign.right,
                      style: AppTypography.boldS1.copyWith(
                        color: AppColors.contentsPrimary,
                      ),
                    ),
                    if (data.gradeIcon != null) ...[
                      const SizedBox(width: AppSpacing.gapContentsXl),
                      SvgPicture.asset(
                        data.gradeIcon!,
                        width: AppSize.iconLg,
                        height: AppSize.iconLg,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      // ── 인터랙션 끝: 카드 리플 ──
    );
  }
}
