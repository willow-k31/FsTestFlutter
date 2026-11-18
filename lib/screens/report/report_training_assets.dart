/// 리포트 트레이닝 에셋 경로 — 허브 Icons 에 같은 모양이 있으면 그것을 씀
class ReportTrainingAssets {
  ReportTrainingAssets._();

  // ── 아이콘 ──

  /// 클럽 등급 S (Figma scorecard/flGrade value=LevelS, size Lg 36 · Md 30)
  /// — 허브 scorecard/gradeS 와 같은 모양 (원 + S)
  static const gradeS = 'assets/app/scorecard/gradeS.svg';

  // ── 이미지 ──

  /// 최근 연습한 클럽 드라이버 (Figma img/clubImg img=driver › 111 1 1) — 서버 이미지 자리
  static const clubDriver = 'assets/images/img/reportClubDriver.png';

  /// 드라이버 바닥 반사 (Figma img/clubImg › 11, 원본에서 보이는 부분만 잘라 4x)
  static const clubDriverReflection =
      'assets/images/img/reportClubDriverReflection.png';

  /// 광고 배너 (Figma ad/img) — 리포트 홈과 같은 시안 캡처
  static const adBanner = 'assets/images/img/reportAdBanner.png';
}
