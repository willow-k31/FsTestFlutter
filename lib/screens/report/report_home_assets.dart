/// 리포트 홈 에셋 경로 — 허브 Icons 에 없는 것은 Figma 레이어 이름으로 받아 둠 (아이콘 이름 확인 필요)
class ReportHomeAssets {
  ReportHomeAssets._();

  // ── 아이콘 ──

  /// 나의 핸디 옆 도움말 16 (Figma help) — 허브 Icons 에 없음
  static const help = 'assets/app/report/help.svg';

  /// 제품 이름 옆 아래 삼각형 12 (Figma arrow/filled state=Down) — 허브 input/filledDown 과 같은 모양
  static const arrowFilledDown = 'assets/app/input/filledDown.svg';

  /// 기록분석 줄 오른쪽 화살표 16 (Figma arrow/title) — 허브 row/titleForward 와 같은 모양
  static const arrowTitle = 'assets/app/row/titleForward.svg';

  // ── 이미지 ──

  /// 나의 핸디 캐릭터 (Figma Impress_nonteeshot6_0043) — 원본 1024 PNG
  static const character = 'assets/images/img/reportCharacter.png';

  /// 광고 배너 (Figma ad/img) — 서버 이미지 자리, 미리보기용 시안 캡처 1x
  static const adBanner = 'assets/images/img/reportAdBanner.png';
}
