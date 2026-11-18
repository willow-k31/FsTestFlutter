/// 클럽 상세 에셋 경로 — 허브 Icons · 이미 있는 리포트 이미지와 같은 모양이면 그것을 씀
class ReportClubDetailAssets {
  ReportClubDetailAssets._();

  // ── 아이콘 ──

  /// 클럽 등급 S (Figma scorecard/flGrade value=LevelS size=Lg 36)
  /// — 허브 scorecard/gradeS 와 같은 모양 (원 + S)
  static const gradeS = 'assets/app/scorecard/gradeS.svg';

  /// 클럽 등급 A · B · C 36 (Figma scorecard/flGrade size=Lg — 시안 11-18)
  /// 허브에 없어 시안에서 받음 — A #555F67 · B #87929C · C #FF9D88
  static const gradeA = 'assets/images/img/reportGradeALg.svg';
  static const gradeB = 'assets/images/img/reportGradeBLg.svg';
  static const gradeC = 'assets/images/img/reportGradeCLg.svg';

  // ── 이미지 ──

  /// 클럽 이미지 110 × 100 (Figma img/ClubImg — 클럽 + 바닥 반사 한 장, 3x) — 서버 이미지 자리
  /// 시안(11-18): 드라이버 · 우드 = driver, 하이브리드 = hybrid, 아이언 = iron
  static const clubDriver = 'assets/images/img/reportClubImgDriver.png';
  static const clubHybrid = 'assets/images/img/reportClubImgHybrid.png';
  static const clubIron = 'assets/images/img/reportClubImgIron.png';
}
