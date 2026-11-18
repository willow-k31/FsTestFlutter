import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'report_club_detail_view.dart';

/// 목표적중률 (Figma graphContainer 375 × 320)
/// lane — U 자 길 280 × 240 (바깥 회색 띠 contents/muted · 안쪽 흰 길 · 가운데 초록 막대 brand 30%)
/// circle — 과녁 230 (회색 r115 · 흰 r75 · 초록 r35)
/// 십자 점선 contents/tertiary · 숫자 bold/h2 + 단위 regular/h3 (가운데 → 밖 순서로 아래로)
class ReportClubDetailTarget extends StatelessWidget {
  const ReportClubDetailTarget({super.key, required this.data});

  final ReportClubDetailTargetData data;

  // 그래프 배치 — 시안 좌표 (토큰 대상 아님). 숫자 가운데 세로 위치 (가운데 · 안 · 바깥 · 밖)
  static const _height = 320.0;
  static const _textShiftX = 0.5;
  static const _laneTextYList = [120.0, 167.0, 215.0, 269.0];
  static const _circleTextYList = [145.0, 199.0, 240.0, 287.0];

  @override
  Widget build(BuildContext context) {
    final yList = data.type == ReportClubDetailTargetType.lane
        ? _laneTextYList
        : _circleTextYList;
    return SizedBox(
      height: _height,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _TargetPainter(type: data.type)),
          ),
          for (var i = 0; i < data.rateList.length && i < yList.length; i++)
            // 가운데 + 0.5 (왼쪽 1 비우고 가운데 정렬)
            Positioned(
              left: _textShiftX * 2,
              right: 0,
              top: yList[i],
              child: FractionalTranslation(
                translation: const Offset(0, -0.5),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: data.rateList[i].valueText,
                        style: AppTypography.boldH2,
                      ),
                      TextSpan(
                        text: data.rateList[i].unitText,
                        style: AppTypography.regularH3,
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.contentsPrimary),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TargetPainter extends CustomPainter {
  _TargetPainter({required this.type});

  final ReportClubDetailTargetType type;

  // 시안 좌표 (토큰 대상 아님)
  // lane — 가운데 x 기준 반폭 140 · 높이 240 · 바깥 둥근 반지름 140 (아래 끝 240) ·
  // 안쪽 90 (아래 끝 190) · 초록 막대 40 (아래 끝 146) · 가로 점선 y 120
  static const _laneShiftX = 0.5;
  static const _laneHalf = 140.0;
  static const _laneHeight = 240.0;
  static const _laneInner = 90.0;
  static const _laneInnerBottom = 190.0;
  static const _laneBar = 40.0;
  static const _laneBarBottom = 146.0;
  static const _laneLineY = 120.0;

  // circle — 가운데 y 145 · 반지름 115 · 75 · 35
  static const _circleY = 145.0;
  static const _circleOuter = 115.0;
  static const _circleMiddle = 75.0;
  static const _circleInner = 35.0;

  static const _dash = 3.0;
  static const _dashGap = 4.0;

  // 토큰 대기: 초록 막대 · 원 투명도 30% (반투명 토큰 없음)
  static const _barOpacity = 0.3;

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
    final band = Paint()..color = AppColors.contentsMuted;
    final white = Paint()..color = AppColors.surfacePrimary;
    final green = Paint()
      ..color = AppColors.contentsBrand.withValues(alpha: _barOpacity);
    final line = Paint()
      ..strokeWidth = AppStroke.thin
      ..color = AppColors.contentsTertiary;

    if (type == ReportClubDetailTargetType.lane) {
      final cx = size.width / 2 + _laneShiftX;
      final clip = Rect.fromLTRB(
        cx - _laneHalf,
        0,
        cx + _laneHalf,
        _laneHeight,
      );
      // 위는 그림 밖으로 길게 이어지는 둥근 막대 — 아래 둥근 끝만 보임
      RRect bar(double half, double bottom) => RRect.fromRectAndRadius(
        Rect.fromLTRB(cx - half, -_laneHeight, cx + half, bottom),
        Radius.circular(half),
      );
      canvas
        ..save()
        ..clipRect(clip)
        ..drawRRect(bar(_laneHalf, _laneHeight), band)
        ..drawRRect(bar(_laneInner, _laneInnerBottom), white)
        ..drawRRect(bar(_laneBar, _laneBarBottom), green)
        ..restore();
      _dashLine(canvas, Offset(cx, 0), Offset(cx, _laneHeight), line);
      _dashLine(
        canvas,
        Offset(cx - _laneHalf, _laneLineY),
        Offset(cx + _laneHalf, _laneLineY),
        line,
      );
      return;
    }

    final c = Offset(size.width / 2, _circleY);
    canvas
      ..drawCircle(c, _circleOuter, band)
      ..drawCircle(c, _circleMiddle, white)
      ..drawCircle(c, _circleInner, green);
    _dashLine(
      canvas,
      c - const Offset(_circleOuter, 0),
      c + const Offset(_circleOuter, 0),
      line,
    );
    _dashLine(
      canvas,
      c - const Offset(0, _circleOuter),
      c + const Offset(0, _circleOuter),
      line,
    );
  }

  @override
  bool shouldRepaint(_TargetPainter old) => old.type != type;
}
