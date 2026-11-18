import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'report_analysis_view.dart';

/// 꺾은선 그래프 (Figma graph 339 × 180) — 점 사이 82.25, 5개면 콘텐츠 폭 그대로,
/// 더 많으면 가로 스크롤(화면 오른쪽 끝까지 보임)
/// 채움 brand-disabled(아래 모서리 radius/md) · 선 brand 2 · 점선(동급 평균) secondary · 점 brand 9
/// 점 위 숫자 bold/h4 (점과 4) — 첫 점은 왼쪽, 끝 점은 오른쪽 맞춤
class ReportAnalysisLineChart extends StatelessWidget {
  const ReportAnalysisLineChart({
    super.key,
    required this.pointList,
    required this.averageRatio,
  });

  final List<ReportAnalysisPointData> pointList;
  final double averageRatio;

  // 그래프 배치 — 시안 좌표 (토큰 대상 아님)
  static const height = 180.0;
  static const _edge = 5.0; // 첫 · 끝 점 중심 ↔ 그래프 끝
  static const _pointGap = 82.25;
  static const _plotTop = 40.0; // 1 일 때 점 중심
  static const _plotBottom = 162.0; // 0 일 때 점 중심
  static const _labelWidth = 80.0;

  // 토큰 대기: 그래프 점 지름 9
  static const dotSize = 9.0;

  static double xOf(int i) => _edge + _pointGap * i;

  static double yOf(double ratio) =>
      _plotBottom - (_plotBottom - _plotTop) * ratio.clamp(0, 1);

  @override
  Widget build(BuildContext context) {
    final n = pointList.length;
    final chartWidth = n < 2 ? _edge * 2 : xOf(n - 1) + _edge;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      // 시안: 넘치는 그래프가 컨테이너 좌우 18 밖(화면 끝)까지 이어짐
      clipBehavior: Clip.none,
      child: SizedBox(
        width: chartWidth,
        height: height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _LinePainter(
                  ratioList: [for (final p in pointList) p.ratio],
                  averageRatio: averageRatio,
                ),
              ),
            ),
            for (var i = 0; i < n; i++) _label(i, n, chartWidth),
          ],
        ),
      ),
    );
  }

  Widget _label(int i, int n, double chartWidth) {
    final text = Text(
      pointList[i].valueText,
      style: AppTypography.boldH4.copyWith(color: AppColors.contentsPrimary),
    );
    final bottom =
        height -
        yOf(pointList[i].ratio) +
        dotSize / 2 +
        AppSpacing.gapContentsSm;
    if (i == 0) return Positioned(left: 0, bottom: bottom, child: text);
    if (i == n - 1) return Positioned(right: 0, bottom: bottom, child: text);
    return Positioned(
      left: xOf(i) - _labelWidth / 2,
      width: _labelWidth,
      bottom: bottom,
      child: Center(child: text),
    );
  }
}

class _LinePainter extends CustomPainter {
  _LinePainter({required this.ratioList, required this.averageRatio});

  final List<double> ratioList;
  final double averageRatio;

  // 점선 — 1 그리고 3 띄움
  static const _dash = 1.0;
  static const _dashGap = 3.0;

  @override
  void paint(Canvas canvas, Size size) {
    final n = ratioList.length;
    if (n == 0) return;
    final points = [
      for (var i = 0; i < n; i++)
        Offset(
          ReportAnalysisLineChart.xOf(i),
          ReportAnalysisLineChart.yOf(ratioList[i]),
        ),
    ];
    final line = Path()..moveTo(points.first.dx, points.first.dy);
    for (final p in points.skip(1)) {
      line.lineTo(p.dx, p.dy);
    }

    // 채움 — 아래 모서리만 둥글게
    final area = Path.from(line)
      ..lineTo(points.last.dx, size.height)
      ..lineTo(points.first.dx, size.height)
      ..close();
    canvas.save();
    canvas.clipRRect(
      RRect.fromLTRBAndCorners(
        points.first.dx,
        0,
        points.last.dx,
        size.height,
        bottomLeft: const Radius.circular(AppRadius.md),
        bottomRight: const Radius.circular(AppRadius.md),
      ),
    );
    canvas.drawPath(area, Paint()..color = AppColors.contentsBrandDisabled);
    canvas.restore();

    // 점선 (동급 평균)
    final y = ReportAnalysisLineChart.yOf(averageRatio);
    final dash = Paint()
      ..strokeWidth = AppStroke.default_
      ..strokeCap = StrokeCap.round
      ..color = AppColors.contentsSecondary;
    final dashes = <Offset>[];
    for (var x = points.first.dx; x < points.last.dx; x += _dash + _dashGap) {
      dashes
        ..add(Offset(x, y))
        ..add(Offset(x + _dash, y));
    }
    canvas.drawPoints(ui.PointMode.lines, dashes, dash);

    // 선 · 점
    canvas.drawPath(
      line,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppStroke.thick
        ..strokeJoin = StrokeJoin.round
        ..color = AppColors.contentsBrand,
    );
    final dot = Paint()..color = AppColors.contentsBrand;
    for (final p in points) {
      canvas.drawCircle(p, ReportAnalysisLineChart.dotSize / 2, dot);
    }
  }

  @override
  bool shouldRepaint(_LinePainter old) =>
      old.ratioList != ratioList || old.averageRatio != averageRatio;
}
