import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import 'report_analysis_assets.dart';
import 'report_analysis_view.dart';

/// 지도 그림 한 장 — 가운데 기준 가로 위치 · 위 · 크기 (시안 좌표)
typedef _Layer = ({
  String asset,
  double shiftX,
  double top,
  double w,
  double h,
});

/// 구역 글자 자리 — 가운데 기준 가로 위치 · 위 · 글자 색
typedef _Spot = ({double shiftX, double top, Color color});

/// 페어웨이 안착률 지도 (Figma graph 339 × 204) — 그림 위에 OB · 벙커 · 러프 · 해저드 글자
class ReportAnalysisFairwayMap extends StatelessWidget {
  const ReportAnalysisFairwayMap({super.key, required this.zoneList});

  /// OB · 벙커 · 러프 · 해저드 순서
  final List<ReportAnalysisZoneData> zoneList;

  // 그림 배치 — 시안 좌표 (토큰 대상 아님)
  static const List<_Layer> _layers = [
    (
      asset: ReportAnalysisAssets.fairwayMap,
      shiftX: -152.74,
      top: 0,
      w: 306.33,
      h: 204.71,
    ),
    (asset: ReportAnalysisAssets.hazard, shiftX: 21.5, top: 118, w: 132, h: 86),
  ];
  static const List<_Spot> _spots = [
    (shiftX: -110.5, top: 30, color: AppColors.contentsPrimary), // OB
    (shiftX: 0.5, top: 29, color: AppColors.contentsPrimary), // 벙커
    (shiftX: -117.5, top: 136, color: AppColors.contentsWhite), // 러프
    (shiftX: 69, top: 141, color: AppColors.contentsPrimary), // 해저드
  ];

  @override
  Widget build(BuildContext context) =>
      _ZoneMap(height: 204, layers: _layers, spots: _spots, zoneList: zoneList);
}

/// 홀컵 적중도 그린 지도 (Figma graph 339 × 180) — 10m · 5m · 3m 구역 위에 글자
class ReportAnalysisGreenMap extends StatelessWidget {
  const ReportAnalysisGreenMap({super.key, required this.zoneList});

  /// 10m · 5m · 3m 순서 (왼쪽 → 오른쪽)
  final List<ReportAnalysisZoneData> zoneList;

  // 그림 배치 — 시안 좌표 (토큰 대상 아님)
  static const List<_Layer> _layers = [
    (
      asset: ReportAnalysisAssets.green10m,
      shiftX: -145.5,
      top: 9.78,
      w: 291.34,
      h: 162.08,
    ),
    (
      asset: ReportAnalysisAssets.green5m,
      shiftX: -58.97,
      top: 31.18,
      w: 193.31,
      h: 103.9,
    ),
    (
      asset: ReportAnalysisAssets.green3m,
      shiftX: 17.13,
      top: 43.07,
      w: 107.18,
      h: 62.24,
    ),
    (
      asset: ReportAnalysisAssets.flag,
      shiftX: 89.54,
      top: 52.49,
      w: 17.54,
      h: 26,
    ),
  ];
  static const List<_Spot> _spots = [
    (shiftX: -96.44, top: 57, color: AppColors.contentsWhite), // 10m
    (shiftX: -19.44, top: 57, color: AppColors.contentsPrimary), // 5m
    (shiftX: 49.56, top: 57, color: AppColors.contentsPrimary), // 3m
  ];

  @override
  Widget build(BuildContext context) =>
      _ZoneMap(height: 180, layers: _layers, spots: _spots, zoneList: zoneList);
}

/// 그림 겹치기 + 구역 글자 (이름 medium/h7 · 값 bold/h2, 가운데 맞춤)
class _ZoneMap extends StatelessWidget {
  const _ZoneMap({
    required this.height,
    required this.layers,
    required this.spots,
    required this.zoneList,
  });

  final double height;
  final List<_Layer> layers;
  final List<_Spot> spots;
  final List<ReportAnalysisZoneData> zoneList;

  static const _labelWidth = 80.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cx = constraints.maxWidth / 2;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              for (final l in layers)
                Positioned(
                  left: cx + l.shiftX,
                  top: l.top,
                  width: l.w,
                  height: l.h,
                  child: SvgPicture.asset(l.asset, fit: BoxFit.fill),
                ),
              for (var i = 0; i < zoneList.length && i < spots.length; i++)
                Positioned(
                  left: cx + spots[i].shiftX - _labelWidth / 2,
                  top: spots[i].top,
                  width: _labelWidth,
                  child: Column(
                    children: [
                      Text(
                        zoneList[i].nameText,
                        style: AppTypography.mediumH7.copyWith(
                          color: spots[i].color,
                        ),
                      ),
                      Text(
                        zoneList[i].valueText,
                        style: AppTypography.boldH2.copyWith(
                          color: spots[i].color,
                        ),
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
