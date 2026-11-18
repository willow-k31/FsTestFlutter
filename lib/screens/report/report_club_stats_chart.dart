import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'contents/report_club_stats_value_label.dart';
import 'report_club_stats_view.dart';

/// 막대 + 꺾은선 그래프 (Figma graph 375 × 320) — 화면 폭 그대로, 넘치는 쪽은 잘림
/// 점 · 막대 가운데 x = 9 + 54 × 순서 (끝 막대는 화면 왼쪽 끝에 걸쳐 보임)
/// 꺾은선: 0% 점선(border/primary) 위, 선 contents/tertiary 2 · 점 흰 바탕 + secondary 테두리
/// 막대: 폭 24 · 위 radius/lg, 바닥 선 border/primary 0.5, 점 → 막대 바닥 세로 점선
/// 숫자 medium/c1 은 점 위 · 막대 위 4, 날짜 medium/c1 secondary 80% 는 막대 바닥 아래 10
class ReportClubStatsChart extends StatelessWidget {
  const ReportClubStatsChart({
    super.key,
    required this.pointList,
    this.previousPointRatio,
    required this.barList,
  });

  final List<ReportClubStatsPointData> pointList;
  final double? previousPointRatio;
  final List<ReportClubStatsBarData> barList;

  // 그래프 배치 — 시안 좌표 (토큰 대상 아님)
  static const height = 320.0;
  static const _firstX = 9.0;
  static const _gap = 54.0;
  static const _lineTop = 45.0; // 꺾은선 1 일 때 점 중심
  static const _lineBottom = 109.0; // 꺾은선 0 일 때 점 중심 = 0% 점선
  static const _barBottom = 292.0; // 막대 바닥 · 바닥 선
  static const _barMaxHeight = 124.0;
  static const _dateTop = 302.0;
  static const _labelWidth = 80.0;

  // 토큰 대기: 막대 폭 24
  static const barWidth = 24.0;

  // 토큰 대기: 꺾은선 점 자리 14 (반지름 3 · 테두리 1.4)
  static const dotBox = 14.0;
  static const dotRadius = 3.0;
  static const dotStroke = 1.4;

  // 토큰 대기: 날짜 글자 투명도 80%
  static const _dateOpacity = 0.8;

  static double xOf(num i) => _firstX + _gap * i;

  static double lineYOf(double ratio) =>
      _lineBottom - (_lineBottom - _lineTop) * ratio.clamp(0, 1);

  static double barTopOf(double ratio) =>
      _barBottom - _barMaxHeight * ratio.clamp(0, 1);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _ChartPainter(
                pointRatioList: [for (final p in pointList) p.ratio],
                previousPointRatio: previousPointRatio,
                barList: barList,
              ),
            ),
          ),
          for (var i = 0; i < barList.length; i++) ...[
            _at(
              i,
              bottom:
                  height -
                  barTopOf(barList[i].ratio) +
                  AppSpacing.gapContentsSm,
              child: ReportClubStatsValueLabel(
                valueText: barList[i].valueText,
                badgeText: barList[i].badgeText,
                isHighlighted: barList[i].isHighlighted,
              ),
            ),
            Positioned(
              left: xOf(i) - _labelWidth / 2,
              width: _labelWidth,
              top: _dateTop,
              child: Opacity(
                opacity: _dateOpacity,
                child: Text(
                  barList[i].dateText,
                  textAlign: TextAlign.center,
                  softWrap: false,
                  style: AppTypography.mediumC1.copyWith(
                    color: AppColors.contentsSecondary,
                  ),
                ),
              ),
            ),
          ],
          for (var i = 0; i < pointList.length; i++)
            _at(
              i,
              bottom: height - lineYOf(pointList[i].ratio) + dotBox / 2,
              child: ReportClubStatsValueLabel(
                valueText: pointList[i].valueText,
                badgeText: pointList[i].badgeText,
                isHighlighted: pointList[i].isHighlighted,
              ),
            ),
        ],
      ),
    );
  }

  Widget _at(int i, {required double bottom, required Widget child}) {
    return Positioned(
      left: xOf(i) - _labelWidth / 2,
      width: _labelWidth,
      bottom: bottom,
      // 라벨은 Column(가운데 정렬)이라 폭 80 안에서 가운데
      child: child,
    );
  }
}

class _ChartPainter extends CustomPainter {
  _ChartPainter({
    required this.pointRatioList,
    required this.previousPointRatio,
    required this.barList,
  });

  final List<double> pointRatioList;
  final double? previousPointRatio;
  final List<ReportClubStatsBarData> barList;

  // 점선 — 2 그리고 3 띄움
  static const _dash = 2.0;
  static const _dashGap = 3.0;

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..strokeWidth = AppStroke.thin
      ..color = AppColors.borderPrimary;

    // 0% 점선 (가로)
    const y0 = ReportClubStatsChart._lineBottom;
    for (var x = 0.0; x < size.width; x += _dash + _dashGap) {
      canvas.drawLine(Offset(x, y0), Offset(x + _dash, y0), grid);
    }

    // 점 → 막대 바닥 점선 (세로)
    final points = [
      for (var i = 0; i < pointRatioList.length; i++)
        Offset(
          ReportClubStatsChart.xOf(i),
          ReportClubStatsChart.lineYOf(pointRatioList[i]),
        ),
    ];
    for (final p in points) {
      for (
        var y = p.dy;
        y < ReportClubStatsChart._barBottom;
        y += _dash + _dashGap
      ) {
        canvas.drawLine(Offset(p.dx, y), Offset(p.dx, y + _dash), grid);
      }
    }

    // 막대 — 위 모서리만 둥글게
    for (var i = 0; i < barList.length; i++) {
      final x = ReportClubStatsChart.xOf(i);
      final top = ReportClubStatsChart.barTopOf(barList[i].ratio);
      canvas.drawRRect(
        RRect.fromLTRBAndCorners(
          x - ReportClubStatsChart.barWidth / 2,
          top,
          x + ReportClubStatsChart.barWidth / 2,
          ReportClubStatsChart._barBottom,
          topLeft: const Radius.circular(AppRadius.lg),
          topRight: const Radius.circular(AppRadius.lg),
        ),
        Paint()..color = barList[i].color,
      );
    }

    // 바닥 선
    canvas.drawLine(
      const Offset(0, ReportClubStatsChart._barBottom),
      Offset(size.width, ReportClubStatsChart._barBottom),
      grid,
    );

    if (points.isEmpty) return;

    // 꺾은선 — 이전 기록이 있으면 화면 밖에서 이어져 들어옴
    final line = Path();
    if (previousPointRatio != null) {
      line
        ..moveTo(
          ReportClubStatsChart.xOf(-1),
          ReportClubStatsChart.lineYOf(previousPointRatio!),
        )
        ..lineTo(points.first.dx, points.first.dy);
    } else {
      line.moveTo(points.first.dx, points.first.dy);
    }
    for (final p in points.skip(1)) {
      line.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      line,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppStroke.thick
        ..strokeJoin = StrokeJoin.round
        ..color = AppColors.contentsTertiary,
    );

    // 점
    final fill = Paint()..color = AppColors.surfacePrimary;
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = ReportClubStatsChart.dotStroke
      ..color = AppColors.contentsSecondary;
    for (final p in points) {
      canvas
        ..drawCircle(p, ReportClubStatsChart.dotRadius, fill)
        ..drawCircle(p, ReportClubStatsChart.dotRadius, ring);
    }
  }

  @override
  bool shouldRepaint(_ChartPainter old) =>
      old.pointRatioList != pointRatioList ||
      old.previousPointRatio != previousPointRatio ||
      old.barList != barList;
}
