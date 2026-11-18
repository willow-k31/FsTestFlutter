/// 클럽 측정 기록 에셋 경로 — 허브 Icons 에 같은 모양이 있으면 그것을 씀
class ReportClubRecordAssets {
  ReportClubRecordAssets._();

  // ── 아이콘 ──

  /// 클럽 등급 S 30 (Figma scorecard/flGrade value=LevelS size=Md)
  /// — 허브 AppReportTrainingList 기본 등급과 같은 파일 (모양 같음)
  static const gradeS = 'assets/app/row_card/flaGradeLevelSMd.svg';

  /// 클럽 등급 B 30 (Figma scorecard/flGrade size=Md — 시안 11-18 첫 줄)
  /// 허브에 없어 시안에서 받음 — 원 #87929C + 흰 B
  static const gradeB = 'assets/images/img/reportGradeBMd.svg';
}
