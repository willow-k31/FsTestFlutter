import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import 'report_analysis_assets.dart';
import 'report_analysis_view.dart';

/// 스코어 분포 · 퍼트 정확도에서 시안에만 있는 하늘색 조각
// 토큰 대기: 반원 그래프 하늘색 #B4F6FF (Semantic 에 없음 — 가까운 토큰 없음)
const reportAnalysisDonutSky = Color(0xFFB4F6FF);

/// 반원 그래프 (Figma graph 339 × 140 › 반원 그래프 260 × 130)
/// 왼쪽 → 위 → 오른쪽으로 조각을 이어 그림, 조각 가운데 글자 bold/h6, 아래 가운데 골프공
class ReportAnalysisDonut extends StatelessWidget {
  const ReportAnalysisDonut({super.key, required this.donutList});

  final List<ReportAnalysisDonutData> donutList;

  // 그래프 배치 — 시안 좌표 (토큰 대상 아님)
  static const _height = 140.0;
  static const _centerY = 135.0;
  static const _outerRadius = 130.0;
  static const _innerRadius = 64.5;
  static const _labelRadius = 96.0;
  static const _labelWidth = 80.0;
  static const _ballTop = 101.5;
  static const _ballWidth = 24.0;
  static const _ballHeight = 35.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cx = constraints.maxWidth / 2;
          final children = <Widget>[
            Positioned.fill(
              child: CustomPaint(
                painter: _DonutPainter(
                  ratioList: [for (final d in donutList) d.ratio],
                  colorList: [for (final d in donutList) d.color],
                ),
              ),
            ),
          ];
          var start = 0.0;
          for (final d in donutList) {
            final angle = math.pi * (1 + start + d.ratio / 2);
            final p = Offset(
              cx + math.cos(angle) * _labelRadius,
              _centerY + math.sin(angle) * _labelRadius,
            );
            children.add(
              Positioned(
                left: p.dx - _labelWidth / 2,
                top: p.dy,
                width: _labelWidth,
                child: FractionalTranslation(
                  translation: const Offset(0, -0.5),
                  child: Text(
                    d.labelText,
                    textAlign: TextAlign.center,
                    style: AppTypography.boldH6.copyWith(color: d.labelColor),
                  ),
                ),
              ),
            );
            start += d.ratio;
          }
          children.add(
            Positioned(
              left: cx - _ballWidth / 2,
              top: _ballTop,
              width: _ballWidth,
              height: _ballHeight,
              child: SvgPicture.asset(ReportAnalysisAssets.ball),
            ),
          );
          return Stack(clipBehavior: Clip.none, children: children);
        },
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter({required this.ratioList, required this.colorList});

  final List<double> ratioList;
  final List<Color> colorList;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, ReportAnalysisDonut._centerY);
    final outer = Rect.fromCircle(
      center: c,
      radius: ReportAnalysisDonut._outerRadius,
    );
    final inner = Rect.fromCircle(
      center: c,
      radius: ReportAnalysisDonut._innerRadius,
    );
    var start = 0.0;
    for (var i = 0; i < ratioList.length; i++) {
      final a0 = math.pi * (1 + start);
      final sweep = math.pi * ratioList[i];
      final path = Path()
        ..arcTo(outer, a0, sweep, true)
        ..arcTo(inner, a0 + sweep, -sweep, false)
        ..close();
      canvas.drawPath(path, Paint()..color = colorList[i]);
      start += ratioList[i];
    }
  }

  @override
  bool shouldRepaint(_DonutPainter old) =>
      old.ratioList != ratioList || old.colorList != colorList;
}
