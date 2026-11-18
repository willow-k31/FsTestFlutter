import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'report_home_view.dart';

/// 기록분석 오각 그래프 (Figma graph 339 × 276) — 원 5겹 · 축 5개 · 동급 평균(회색) 위에 나(초록 30% + 선)
/// 꼭짓점 이름은 그래프 둘레에, 아래 범례 '나 · 동급 평균'
class ReportHomeRadar extends StatelessWidget {
  const ReportHomeRadar({
    super.key,
    required this.radarList,
    required this.legendMeText,
    required this.legendAverageText,
  });

  /// 위 → 오른쪽 → 오른쪽 아래 → 왼쪽 아래 → 왼쪽
  final List<ReportHomeRadarData> radarList;
  final String legendMeText;
  final String legendAverageText;

  // 그래프 배치 — 시안 좌표 (토큰 대상 아님). 가운데 기준 가로 위치 · 위에서 세로 위치
  static const _height = 276.0;
  static const _graphTop = 27.0;
  static const _graphSize = 180.0;
  static const _graphShiftX = -2.0;
  static const _legendTop = 258.0;
  static const _labelPositions = <(double, double)>[
    (0, 0), // 위 (드라이버 거리)
    (118.5, 78), // 오른쪽 (샌드 세이브율)
    (44.5, 194), // 오른쪽 아래 (퍼팅)
    (-50.5, 194), // 왼쪽 아래 (그린 적중률)
    (-118.5, 78), // 왼쪽 (페어웨이 안착률)
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cx = constraints.maxWidth / 2;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: cx + _graphShiftX - _graphSize / 2,
                top: _graphTop,
                width: _graphSize,
                height: _graphSize,
                child: CustomPaint(
                  painter: _RadarPainter(
                    myRatioList: [for (final r in radarList) r.myRatio],
                    averageRatioList: [
                      for (final r in radarList) r.averageRatio,
                    ],
                  ),
                ),
              ),
              for (
                var i = 0;
                i < radarList.length && i < _labelPositions.length;
                i++
              )
                Positioned(
                  left: 0,
                  right: 0,
                  top: _labelPositions[i].$2,
                  child: Transform.translate(
                    offset: Offset(_labelPositions[i].$1, 0),
                    child: Center(child: _Label(data: radarList[i])),
                  ),
                ),
              Positioned(
                left: 0,
                right: 0,
                top: _legendTop,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _Legend(color: AppColors.contentsBrand, text: legendMeText),
                    const SizedBox(width: AppSpacing.gapContainerSm),
                    _Legend(
                      color: AppColors.contentsMuted,
                      text: legendAverageText,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// 꼭짓점 이름 bold/h6 secondary (가운데 맞춤) + 값 알약 (사이 4)
class _Label extends StatelessWidget {
  const _Label({required this.data});

  final ReportHomeRadarData data;

  // 토큰 대기: 값 알약 높이 20
  static const _pillHeight = 20.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          data.labelText,
          textAlign: TextAlign.center,
          style: AppTypography.boldH6.copyWith(
            color: AppColors.contentsSecondary,
          ),
        ),
        if (data.valueText != null) ...[
          const SizedBox(height: AppSpacing.gapContentsSm),
          Container(
            height: _pillHeight,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.paddingContentsSm,
            ),
            decoration: BoxDecoration(
              // 토큰 대기: 값 알약 바탕 #1FA856 (가장 가까운 background/brand #22BB5F 사용)
              color: AppColors.backgroundBrand,
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  data.valueText!,
                  style: AppTypography.boldC2.copyWith(
                    color: AppColors.contentsWhite,
                  ),
                ),
                if (data.unitText != null)
                  Text(
                    data.unitText!,
                    style: AppTypography.regularC3.copyWith(
                      color: AppColors.contentsWhite,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// 범례 — 점 8 + 사이 6 + medium/c1 secondary
class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.text});

  final Color color;
  final String text;

  // 토큰 대기: 범례 점 지름 8
  static const _dotSize = 8.0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: _dotSize,
          height: _dotSize,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: AppSpacing.gapContentsMd),
        Text(
          text,
          style: AppTypography.mediumC1.copyWith(
            color: AppColors.contentsSecondary,
          ),
        ),
      ],
    );
  }
}

/// 원 5겹(border/primary 0.5) · 축(border/tertiary 0.5) · 동급 평균(surface/secondary) · 나(brand 30% + brand 선 1)
class _RadarPainter extends CustomPainter {
  _RadarPainter({required this.myRatioList, required this.averageRatioList});

  final List<double> myRatioList;
  final List<double> averageRatioList;

  static const _ringCount = 5;

  // 토큰 대기: 나 영역 채움 brand 30%
  static const _myFillOpacity = 0.3;

  Offset _point(Offset c, double r, int i, int n) {
    final angle = -math.pi / 2 + 2 * math.pi * i / n;
    return c + Offset(math.cos(angle), math.sin(angle)) * r;
  }

  Path _polygon(Offset c, double r, List<double> ratioList) {
    final path = Path();
    for (var i = 0; i < ratioList.length; i++) {
      final p = _point(c, r * ratioList[i].clamp(0, 1), i, ratioList.length);
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    return path..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    final n = myRatioList.length;

    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppStroke.thin
      ..color = AppColors.borderPrimary;
    for (var k = 1; k <= _ringCount; k++) {
      canvas.drawCircle(c, r * k / _ringCount - AppStroke.thin / 2, ring);
    }

    final axis = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppStroke.thin
      ..color = AppColors.borderTertiary;
    for (var i = 0; i < n; i++) {
      canvas.drawLine(c, _point(c, r, i, n), axis);
    }

    if (averageRatioList.length == n) {
      canvas.drawPath(
        _polygon(c, r, averageRatioList),
        Paint()..color = AppColors.surfaceSecondary,
      );
    }

    final me = _polygon(c, r, myRatioList);
    canvas.drawPath(
      me,
      Paint()
        ..color = AppColors.contentsBrand.withValues(alpha: _myFillOpacity),
    );
    canvas.drawPath(
      me,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppStroke.default_
        ..strokeJoin = StrokeJoin.round
        ..color = AppColors.contentsBrand,
    );
  }

  @override
  bool shouldRepaint(_RadarPainter old) =>
      old.myRatioList != myRatioList ||
      old.averageRatioList != averageRatioList;
}
