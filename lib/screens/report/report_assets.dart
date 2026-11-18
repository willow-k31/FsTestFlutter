/// report 메뉴 에셋 경로 — 허브 Icons 에 없는 것은 Figma 이름으로 받아 둠 (아이콘 이름 확인 필요)
class ReportAssets {
  ReportAssets._();

  // ── 공용 (report/screenList) ──

  /// 홀인원 배지 12 (Figma scorecard/gameBadge type=Holeinone size=Sm)
  static const gameHoleinone = 'assets/app/scorecard/gameHoleinone.svg';

  /// 이글 배지 12
  static const gameEagle = 'assets/app/scorecard/gameEagle.svg';

  /// 콘도르 배지 12
  static const gameCondor = 'assets/app/scorecard/gameCondor.svg';

  /// 알바트로스 배지 12
  static const gameAlbatross = 'assets/app/scorecard/gameAlbatross.svg';

  // ── 경기 방식 (scorecard/gameMode) — 시안(11-18): 줄마다 표시 ──

  /// 스트로크 16 (노랑 한 사람)
  static const modeStrokeSm = 'assets/app/report/gameModeStrokeSm.svg';

  /// 포섬/포볼 16 (파랑 두 사람)
  static const modeFoursomeSm = 'assets/app/report/gameModeFoursomeSm.svg';

  /// 대회 16 (트로피) — 아이콘 이름 확인 필요
  static const modeCompetitionSm = 'assets/app/scorecard/modeCompetitionSm.svg';

  /// 멀티플레이 16 (초록 세 사람) — 아이콘 이름 확인 필요
  static const modeMultiSm = 'assets/app/scorecard/modeMultiSm.svg';

  /// 챌린지 16 (불꽃) — 아이콘 이름 확인 필요
  static const modeChallengeSm = 'assets/app/scorecard/modeChallengeSm.svg';

  /// 멀티플레이 24 — 베스트 카드
  static const modeMultiLg = 'assets/app/row_card/gameModeMultiLg.svg';

  /// 챌린지 24 (불꽃) — 베스트 카드 · 아이콘 이름 확인 필요
  static const modeChallengeLg = 'assets/app/scorecard/modeChallengeLg.svg';
}

/// 경기 방식 — 스코어카드 목록의 유형 칩(스트로크 · 대회 · 포섬/포볼 · 멀티플레이 · 챌린지)과 같은 갈래
enum ReportGameMode {
  stroke,
  foursome,
  competition,
  multi,
  challenge;

  /// 줄(report/screenList) 메타 아이콘 16
  String get iconSm => switch (this) {
    ReportGameMode.stroke => ReportAssets.modeStrokeSm,
    ReportGameMode.foursome => ReportAssets.modeFoursomeSm,
    ReportGameMode.competition => ReportAssets.modeCompetitionSm,
    ReportGameMode.multi => ReportAssets.modeMultiSm,
    ReportGameMode.challenge => ReportAssets.modeChallengeSm,
  };

  /// 베스트 카드 오른쪽 위 아이콘 24 — 시안에 있는 멀티 · 챌린지만 (나머지는 시안 없음 → 안 그림)
  String? get iconLg => switch (this) {
    ReportGameMode.multi => ReportAssets.modeMultiLg,
    ReportGameMode.challenge => ReportAssets.modeChallengeLg,
    _ => null,
  };
}
