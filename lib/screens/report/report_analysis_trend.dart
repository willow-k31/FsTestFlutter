import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'report_analysis_line_chart.dart';
import 'report_analysis_summary.dart';
import 'report_analysis_view.dart';

/// 추이 (Figma graph 375 × 274) — 좌우 18, 제목 · 평균 → 40 → 꺾은선 그래프 180
class ReportAnalysisTrend extends StatelessWidget {
  const ReportAnalysisTrend({
    super.key,
    required this.summary,
    required this.pointList,
    required this.averageRatio,
  });

  final ReportAnalysisSummaryData summary;
  final List<ReportAnalysisPointData> pointList;
  final double averageRatio;

  // 토큰 대기: 제목 ↔ 그래프 40 (Figma s-40 — gap 토큰 없음, padding/container/lg 값 사용)
  static const _chartGap = AppSpacing.paddingContainerLg;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.paddingGlobal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ReportAnalysisSummary(data: summary),
          const SizedBox(height: _chartGap),
          ReportAnalysisLineChart(
            pointList: pointList,
            averageRatio: averageRatio,
          ),
        ],
      ),
    );
  }
}
