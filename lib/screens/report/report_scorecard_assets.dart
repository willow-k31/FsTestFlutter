/// 스코어카드 목록 에셋 경로 — 공용 ReportAssets 와 따로 둠 (스코어카드 목록 전용)
class ReportScorecardAssets {
  ReportScorecardAssets._();

  /// 경기 방식 멀티 24 (Figma scorecard/gameMode mode=Multi size=Lg)
  /// — 허브 row_card 아이콘과 그림이 같아 그대로 씀
  static const gameModeMultiLg = 'assets/app/row_card/gameModeMultiLg.svg';

  /// 광고 배너 예시 339×90 (Figma ad › img 37696:9405 을 이미지로 내보냄)
  /// — 실제는 서버 이미지. 시안 값 확인용 샘플
  static const adBannerSample = 'assets/images/img/scorecardAdBanner.png';
}
