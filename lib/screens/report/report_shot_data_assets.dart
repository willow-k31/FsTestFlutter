/// 샷 데이터 에셋 경로 — 허브 Icons 에 같은 모양이 있으면 그것을 씀
class ReportShotDataAssets {
  ReportShotDataAssets._();

  // ── 아이콘 ──

  /// 비교 상대 이름 옆 ▾ 12 (Figma arrow/filled state=Down)
  /// — 허브 scorecard/filledDown 과 같은 모양
  static const arrowDown = 'assets/app/scorecard/filledDown.svg';

  // ── 이미지 ──

  /// 기본 프로필 72 (Figma img/Profile type=Default) — 사진이 없을 때
  static const profileDefault = 'assets/images/img/reportProfileDefault.svg';

  // 시안 예시 프로필 사진은 실제 인물 사진이라 넣지 않음 — 샘플은 기본 프로필(myImage null)
}
