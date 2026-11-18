/// 스코어카드 상세 에셋 경로 — 허브 Icons 에 없는 것은 Figma 이름으로 받아 둠 (아이콘 이름 확인 필요)
class ReportScorecardDetailAssets {
  ReportScorecardDetailAssets._();

  /// 경기 방식 스트로크 16 (Figma scorecard/gameMode mode=Stroke size=Sm)
  static const gameModeStrokeSm = 'assets/app/report/gameModeStrokeSm.svg';

  /// 경기 방식 포썸 16 (Figma scorecard/gameMode mode=Foursome size=Sm)
  static const gameModeFoursomeSm = 'assets/app/report/gameModeFoursomeSm.svg';

  /// 홀 넘김 화살표 16 (Figma arrow/title direction=Forward)
  /// — 허브 row titleForward 와 그림이 같아 그대로 씀. Back 은 좌우로 뒤집어 그림
  static const arrowTitleForward = 'assets/app/row/titleForward.svg';

  /// 라운드분석 평가 등급 22 (Figma scorecard/flGrade) — S 는 허브 것, A · B · C 는 시안(11-18)에서 받음
  static const gradeS = 'assets/app/scorecard/gradeS.svg';
  static const gradeA = 'assets/app/report/scorecardGradeA.svg';
  static const gradeB = 'assets/app/report/scorecardGradeB.svg';
  static const gradeC = 'assets/app/report/scorecardGradeC.svg';

  /// 기본 프로필 (사진 없음) — 샷 데이터 화면과 같은 그림
  static const profileDefault = 'assets/images/img/reportProfileDefault.svg';

  // ── 시안 예시 이미지 (실제는 서버 이미지) ──
  // 프로필 사진 예시는 실제 인물 사진이라 넣지 않음 — 기본 프로필로 대신

  /// 팀 로고 예시 — Figma img/Profile ACE · EPIC · BEST 의 Layer_1
  static const teamAce = 'assets/images/img/scorecardTeamAce.svg';
  static const teamEpic = 'assets/images/img/scorecardTeamEpic.svg';
  static const teamBest = 'assets/images/img/scorecardTeamBest.svg';
}
