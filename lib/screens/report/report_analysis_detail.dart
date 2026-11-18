import 'package:flutter/material.dart';

import '../../components/label/app_label.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_analysis_count_item.dart';
import 'report_analysis_donut.dart';
import 'report_analysis_shot.dart';
import 'report_analysis_summary.dart';
import 'report_analysis_view.dart';
import 'report_analysis_zone_map.dart';

/// 구분선 아래 분석 (Figma ScoreDistribution) — 좌우 18 · 아래 40
/// 제목 · 날짜 → 20 → 그림 → 30 → 기록 줄(폭 260 가운데, 사이 12)
/// summary 종류는 제목 · 배지 · 평균 → 30 → 기록 줄
class ReportAnalysisDetail extends StatelessWidget {
  const ReportAnalysisDetail({super.key, required this.detail});

  final ReportAnalysisDetailData detail;

  // 토큰 대기: 기록 줄 폭 260
  static const _countWidth = 260.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.paddingGlobal,
        0,
        AppSpacing.paddingGlobal,
        AppSpacing.paddingScreenBottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (detail.type == ReportAnalysisDetailType.summary &&
              detail.summary != null)
            ReportAnalysisSummary(data: detail.summary!)
          else ...[
            _Title(
              titleText: detail.titleText ?? '',
              dateText: detail.dateText,
            ),
            const SizedBox(height: AppSpacing.gapContainerSm),
            _graph(),
          ],
          if (detail.countList.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.gapContainerMd),
            Center(
              child: SizedBox(
                width: _countWidth,
                child: Column(
                  children: [
                    for (var i = 0; i < detail.countList.length; i++) ...[
                      if (i > 0)
                        const SizedBox(height: AppSpacing.gapContents2xl),
                      ReportAnalysisCountItem(data: detail.countList[i]),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _graph() => switch (detail.type) {
    ReportAnalysisDetailType.donut => ReportAnalysisDonut(
      donutList: detail.donutList,
    ),
    ReportAnalysisDetailType.shot =>
      detail.shot == null
          ? const SizedBox.shrink()
          : ReportAnalysisShot(data: detail.shot!),
    ReportAnalysisDetailType.fairway => ReportAnalysisFairwayMap(
      zoneList: detail.zoneList,
    ),
    ReportAnalysisDetailType.green => ReportAnalysisGreenMap(
      zoneList: detail.zoneList,
    ),
    ReportAnalysisDetailType.summary => const SizedBox.shrink(),
  };
}

/// 제목(labelContents) ↔ 날짜 regular/h8 tertiary
class _Title extends StatelessWidget {
  const _Title({required this.titleText, this.dateText});

  final String titleText;
  final String? dateText;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: AppLabel(titleText: titleText, hasCount: false)),
        if (dateText != null)
          Text(
            dateText!,
            style: AppTypography.regularH8.copyWith(
              color: AppColors.contentsTertiary,
            ),
          ),
      ],
    );
  }
}
