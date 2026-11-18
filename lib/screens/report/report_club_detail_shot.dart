import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'report_club_detail_view.dart';

/// 샷분포도 (Figma graphContainer 375 × 320) — 과녁 251 × 250 (가운데 기준) 위에
/// 십자 점선 contents/secondary · 대각선 contents/tertiary 30% · 초록 타원 brand 30% · 샷 점 contents/primary
/// 왼쪽 위 앞, 뒤 차이 · 오른쪽 위 좌,우 차이 (bold/h6)
class ReportClubDetailShot extends StatelessWidget {
  const ReportClubDetailShot({super.key, required this.data});

  final ReportClubDetailShotData data;

  // 그래프 배치 — 시안 좌표 (토큰 대상 아님)
  static const _height = 320.0;
  static const _textSide = 24.0;
  static const _titleTop = 32.0;
  static const _valueTop = 53.0;

  @override
  Widget build(BuildContext context) {
    final titleStyle = AppTypography.boldH6.copyWith(
      color: AppColors.contentsSecondary,
    );
    final valueStyle = AppTypography.boldH6.copyWith(
      color: AppColors.contentsPrimary,
    );
    return SizedBox(
      height: _height,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _ShotPainter(data: data)),
          ),
          Positioned(
            left: _textSide,
            top: _titleTop,
            child: Text(data.frontBackTitleText, style: titleStyle),
          ),
          Positioned(
            left: _textSide,
            top: _valueTop,
            child: Text(data.frontBackValueText, style: valueStyle),
          ),
          Positioned(
            right: _textSide,
            top: _titleTop,
            child: Text(data.sideTitleText, style: titleStyle),
          ),
          Positioned(
            right: _textSide,
            top: _valueTop,
            child: Text(data.sideValueText, style: valueStyle),
          ),
        ],
      ),
    );
  }
}

class _ShotPainter extends CustomPainter {
  _ShotPainter({required this.data});

  final ReportClubDetailShotData data;

  // 시안 좌표 (토큰 대상 아님) — 과녁 반지름 가로 125.57 · 세로 125
  static const _radiusX = 125.57;
  static const _radiusY = 125.0;
  static const _dash = 3.4;
  static const _dashGap = 4.6;
  static const _pointRadius = 2.27;

  // 토큰 대기: 대각선 투명도 30% · 초록 타원 투명도 30% (반투명 토큰 없음)
  static const _diagonalOpacity = 0.3;
  static const _areaOpacity = 0.3;

  void _dashLine(Canvas canvas, Offset from, Offset to, Paint paint) {
    final total = (to - from).distance;
    final dir = (to - from) / total;
    final points = <Offset>[];
    for (var d = 0.0; d < total; d += _dash + _dashGap) {
      points
        ..add(from + dir * d)
        ..add(from + dir * math.min(d + _dash, total));
    }
    canvas.drawPoints(ui.PointMode.lines, points, paint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    Offset at(Offset ratio) =>
        center + Offset(ratio.dx * _radiusX, ratio.dy * _radiusY);

    // 대각선 2개 — 과녁 타원 안쪽만
    final oval = Rect.fromCenter(
      center: center,
      width: _radiusX * 2,
      height: _radiusY * 2,
    );
    final diagonal = Paint()
      ..strokeWidth = AppStroke.thin
      ..color = AppColors.contentsTertiary.withValues(alpha: _diagonalOpacity);
    canvas
      ..save()
      ..clipPath(Path()..addOval(oval));
    final d = Offset(_radiusX, _radiusY);
    canvas
      ..drawLine(center - d, center + d, diagonal)
      ..drawLine(
        center + Offset(d.dx, -d.dy),
        center + Offset(-d.dx, d.dy),
        diagonal,
      )
      ..restore();

    // 십자 점선
    final cross = Paint()
      ..strokeWidth = AppStroke.thin
      ..color = AppColors.contentsSecondary;
    _dashLine(
      canvas,
      center - const Offset(0, _radiusY),
      center + const Offset(0, _radiusY),
      cross,
    );
    _dashLine(
      canvas,
      center - const Offset(_radiusX, 0),
      center + const Offset(_radiusX, 0),
      cross,
    );

    // 초록 타원 (샷이 모인 범위)
    canvas.drawOval(
      Rect.fromCenter(
        center: at(data.areaCenter),
        width: data.areaRadius.width * _radiusX * 2,
        height: data.areaRadius.height * _radiusY * 2,
      ),
      Paint()..color = AppColors.contentsBrand.withValues(alpha: _areaOpacity),
    );

    // 샷 점
    final point = Paint()..color = AppColors.contentsPrimary;
    for (final p in data.pointList) {
      canvas.drawCircle(at(p), _pointRadius, point);
    }
  }

  @override
  bool shouldRepaint(_ShotPainter old) => old.data != data;
}
