/// 기록 분석 에셋 경로 — 허브 Icons 에 없는 것은 Figma 레이어 이름으로 받아 둠 (아이콘 이름 확인 필요)
class ReportAnalysisAssets {
  ReportAnalysisAssets._();

  // ── 아이콘 ──

  /// 앱 바 공유 24 (Figma appbar/share) — 허브 Icons 에 없음
  static const share = 'assets/app/report/share.svg';

  // ── 이미지 (그림 — 값으로 바뀌지 않는 부분) ──

  /// 반원 · 부채꼴 그래프 가운데 티 위 골프공 24 × 35 (Figma ball)
  static const ball = 'assets/images/img/reportAnalysisBall.svg';

  /// 페어웨이 지도 306 × 205 (Figma map_graphic — 러프 · 페어웨이 · 벙커 · 깃발)
  static const fairwayMap = 'assets/images/img/reportAnalysisFairwayMap.svg';

  /// 페어웨이 지도 해저드 물 132 × 86 (Figma Blob 7)
  static const hazard = 'assets/images/img/reportAnalysisHazard.svg';

  /// 그린 지도 10m · 5m · 3m 구역 (Figma Path 4 × 3)
  static const green10m = 'assets/images/img/reportAnalysisGreen10m.svg';
  static const green5m = 'assets/images/img/reportAnalysisGreen5m.svg';
  static const green3m = 'assets/images/img/reportAnalysisGreen3m.svg';

  /// 그린 지도 깃발 17.5 × 26 (Figma flag)
  static const flag = 'assets/images/img/reportAnalysisFlag.svg';
}
