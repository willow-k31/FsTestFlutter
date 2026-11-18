/// 스코어카드 공유 에셋 경로 — 공용 ReportAssets 와 따로 둠 (공유 화면 전용)
class ReportScorecardShareAssets {
  ReportScorecardShareAssets._();

  /// FRIENDS SCREEN 로고 122×12 (Figma bi/logo, 흰색) — 이름 확인 필요
  static const biLogo = 'assets/app/report/biLogo.svg';

  /// 배경 고르기 — 캐릭터 (Figma 'Character icon container' › _1, 여러 색)
  /// — 레이어 이름이 '_1' 이라 이름을 지어 둠 (이름 확인 필요)
  static const backgroundCharacter =
      'assets/app/report/scorecardShareCharacter.svg';

  /// 배경 고르기 — 코스 24×30 (Figma main/course, 여러 색)
  static const backgroundCourse = 'assets/app/report/course.svg';

  /// 배경 고르기 — 카메라 32 (Figma scorecard/scorecardShareCamera)
  static const backgroundCamera = 'assets/app/report/scorecardShareCamera.svg';

  /// 배경 고르기 — 앨범 24 (Figma scorecard/scorecardSharePic, 여러 색)
  static const backgroundAlbum = 'assets/app/report/scorecardSharePic.svg';

  /// 공유 카드 배경 예시 — 캐릭터 사진 (Figma 템플릿 A 의 이미지 채움을 내보냄)
  /// — 실제는 사용자 · 시스템 이미지. 시안 값 확인용 샘플
  static const backgroundSample =
      'assets/images/bg/scorecardShareCharacter.png';

  /// 레이아웃 고르기 썸네일 A~F (Figma img_layout 의 이미지 채움을 내보냄)
  static const layoutA = 'assets/images/img/scorecardShareLayoutA.png';
  static const layoutB = 'assets/images/img/scorecardShareLayoutB.png';
  static const layoutC = 'assets/images/img/scorecardShareLayoutC.png';
  static const layoutD = 'assets/images/img/scorecardShareLayoutD.png';
  static const layoutE = 'assets/images/img/scorecardShareLayoutE.png';
  static const layoutF = 'assets/images/img/scorecardShareLayoutF.png';
}
