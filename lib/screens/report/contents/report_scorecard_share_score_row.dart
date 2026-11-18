import 'package:flutter/material.dart';

import '../../../theme/app_tokens.dart';
import '../report_scorecard_share_style.dart';

/// 기본형 카드 점수 한 줄 — 높이 36 · 좌우 padding/contents/xs 8 · 제목 칸 44(가운데) + 12 + 값 칸(양끝 정렬).
/// 허브 AppScoreRow(좌우 18 · 제목 33 · 16)와 간격이 달라 줄만 따로 그리고, 칸은 허브 AppScorecardCell ·
/// AppScorecardMatchCell 을 그대로 쓴다 (Figma Report/scorecardHoleILabel · scorecardHoleInfo ·
/// strokeScore · scorecardPutt · matchScore 를 카드 폭 339 에 맞춘 인스턴스)
class ReportScorecardShareScoreRow extends StatelessWidget {
  const ReportScorecardShareScoreRow({
    super.key,
    required this.titleText,
    required this.cells,
    this.isLabel = false,
  });

  /// 'HOLE' · 'PAR' · 'SCORE' · 'PUTT' · 'Match'
  final String titleText;

  /// 9홀 + 합계 10칸
  final List<Widget> cells;

  /// HOLE 줄 — surface/secondary 바탕
  final bool isLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ReportScorecardShareStyle.scoreRowHeight,
      color: isLabel ? AppColors.surfaceSecondary : AppColors.surfacePrimary,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingContentsXs,
      ),
      child: Row(
        spacing: AppSpacing.gapContents2xl,
        children: [
          SizedBox(
            width: ReportScorecardShareStyle.scoreTitleWidth,
            child: Text(
              titleText,
              textAlign: TextAlign.center,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.visible,
              style: AppTypography.mediumC1.copyWith(
                color: AppColors.contentsSecondary,
              ),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: cells,
            ),
          ),
        ],
      ),
    );
  }
}
