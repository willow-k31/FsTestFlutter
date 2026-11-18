import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import 'report_analysis_assets.dart';
import 'report_analysis_view.dart';

/// 드라이버 샷 분석 부채꼴 (Figma graph 339 × 140 › 드라이버샷분석 161 × 113)
/// 티(골프공) 오른쪽 아래 꼭짓점에서 0° ~ 50° 부채꼴 — 바깥 띠 surface/secondary · 안쪽 초록 부채꼴 ·
/// 테두리 brand-light · 점선(비교 각도) tertiary + 끝 점 · 나의 선 brand 2 + 끝 동그라미 · 각도 bold/h2 brand
class ReportAnalysisShot extends StatelessWidget {
  const ReportAnalysisShot({super.key, required this.data});

  final ReportAnalysisShotData data;

  // 그래프 배치 — 시안 좌표 (토큰 대상 아님). 가운데 기준 가로 위치 · 위에서 세로 위치
  static const _height = 140.0;
  static const _originShiftX = -61.0;
  static const _originY = 126.3;
  static const _maxDegree = 50.0;
  static const _myLength = 146.0;
  static const _angleTextGap = 14.0;
  static const _angleTextShiftY = -5.0;
  static const _ballShiftX = -97.5;
  static const _ballTop = 96.5;
  static const _ballWidth = 24.0;
  static const _ballHeight = 35.0;

  static Offset _direction(double ratio) {
    final rad = -_maxDegree * ratio.clamp(0, 1) * math.pi / 180;
    return Offset(math.cos(rad), math.sin(rad));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final origin = Offset(
            constraints.maxWidth / 2 + _originShiftX,
            _originY,
          );
          final end = origin + _direction(data.myRatio) * _myLength;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _ShotPainter(
                    origin: origin,
                    myRatio: data.myRatio,
                    referenceRatioList: data.referenceRatioList,
                  ),
                ),
              ),
              Positioned(
                left: constraints.maxWidth / 2 + _ballShiftX,
                top: _ballTop,
                width: _ballWidth,
                height: _ballHeight,
                child: SvgPicture.asset(ReportAnalysisAssets.ball),
              ),
              Positioned(
                left: end.dx + _angleTextGap,
                top: end.dy + _angleTextShiftY,
                child: FractionalTranslation(
                  translation: const Offset(0, -0.5),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: data.angleText,
                          style: AppTypography.boldH2,
                        ),
                        TextSpan(
                          text: data.angleUnitText,
                          style: AppTypography.regularH3,
                        ),
                      ],
                    ),
                    style: const TextStyle(color: AppColors.contentsBrand),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ShotPainter extends CustomPainter {
  _ShotPainter({
    required this.origin,
    required this.myRatio,
    required this.referenceRatioList,
  });

  final Offset origin;
  final double myRatio;
  final List<double> referenceRatioList;

  // 시안 좌표 (토큰 대상 아님)
  static const _bandOuter = 151.5;
  static const _bandInner = 125.0;
  static const _innerSector = 28.0;
  static const _edgeLength = 155.0;
  static const _baseLength = 161.5;
  static const _referenceLength = 148.0;
  static const _referenceDot = 1.85;
  static const _myDot = 4.0;
  static const _dash = 1.0;
  static const _dashGap = 3.0;

  @override
  void paint(Canvas canvas, Size size) {
    final sweep = -ReportAnalysisShot._maxDegree * math.pi / 180;

    Path sector(double r) => Path()
      ..moveTo(origin.dx, origin.dy)
      ..arcTo(Rect.fromCircle(center: origin, radius: r), 0, sweep, false)
      ..close();

    // 바깥 띠 · 안쪽 흰 부채꼴 · 꼭짓점 초록 부채꼴
    canvas.drawPath(
      sector(_bandOuter),
      Paint()..color = AppColors.surfaceSecondary,
    );
    canvas.drawPath(
      sector(_bandInner),
      Paint()..color = AppColors.surfacePrimary,
    );
    canvas.drawPath(
      sector(_innerSector),
      Paint()..color = AppColors.contentsBrandLight,
    );

    // 부채꼴 테두리 (위 50° · 바닥)
    final edge = Paint()
      ..strokeWidth = AppStroke.default_
      ..color = AppColors.contentsBrandLight;
    canvas.drawLine(
      origin,
      origin + ReportAnalysisShot._direction(1) * _edgeLength,
      edge,
    );
    canvas.drawLine(origin, origin + const Offset(_baseLength, 0), edge);

    // 비교 각도 점선 + 끝 점
    final dash = Paint()
      ..strokeWidth = AppStroke.default_
      ..strokeCap = StrokeCap.round
      ..color = AppColors.contentsTertiary;
    final dot = Paint()..color = AppColors.contentsSecondary;
    for (final r in referenceRatioList) {
      final dir = ReportAnalysisShot._direction(r);
      final points = <Offset>[];
      for (var d = 0.0; d < _referenceLength; d += _dash + _dashGap) {
        points
          ..add(origin + dir * d)
          ..add(origin + dir * (d + _dash));
      }
      canvas.drawPoints(ui.PointMode.lines, points, dash);
      canvas.drawCircle(origin + dir * _referenceLength, _referenceDot, dot);
    }

    // 나의 선 + 끝 동그라미 (흰 바탕 · brand 2)
    final end =
        origin +
        ReportAnalysisShot._direction(myRatio) * ReportAnalysisShot._myLength;
    final my = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppStroke.thick
      ..color = AppColors.contentsBrand;
    canvas.drawLine(origin, end, my);
    canvas.drawCircle(end, _myDot, Paint()..color = AppColors.surfacePrimary);
    canvas.drawCircle(end, _myDot, my);
  }

  @override
  bool shouldRepaint(_ShotPainter old) =>
      old.origin != origin ||
      old.myRatio != myRatio ||
      old.referenceRatioList != referenceRatioList;
}
