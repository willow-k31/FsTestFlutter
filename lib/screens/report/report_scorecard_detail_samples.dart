import '../../components/container/app_container.dart';
import '../../components/scorecard/app_report_table.dart';
import '../../components/scorecard/app_scorecard.dart';
import 'contents/report_scorecard_detail_avatar.dart';
import 'report_scorecard_detail_assets.dart';
import 'report_scorecard_detail_view.dart';

/// 스코어카드 상세 시안 예시 값 (Figma 02.0.CategoryHome_Report_Scorecard_Detail_* 그대로)
class ReportScorecardDetailSamples {
  ReportScorecardDetailSamples._();

  // ── 스코어카드 줄 ──

  static const _parList = ['5', '4', '3', '4', '4', '5', '4', '3', '4'];

  static const List<AppScoreEntry> _scoreList = [
    (scoreNum: '3', state: AppScoreState.eagle),
    (scoreNum: '3', state: AppScoreState.birdie),
    (scoreNum: '3', state: AppScoreState.par),
    (scoreNum: '5', state: AppScoreState.bogey),
    (scoreNum: '6', state: AppScoreState.doubleBogey),
    (scoreNum: '5', state: AppScoreState.par),
    (scoreNum: '5', state: AppScoreState.bogey),
    (scoreNum: '3', state: AppScoreState.par),
    (scoreNum: '2', state: AppScoreState.eagle),
  ];

  static const _puttList = ['0', '1', '1', '2', '2', '1', '1', '1', '1'];

  static const List<AppMatchEntry> _matchList = [
    (state: AppMatchState.dn, scoreNum: ''),
    (state: AppMatchState.up, scoreNum: ''),
    (state: AppMatchState.as_, scoreNum: ''),
    (state: AppMatchState.scoreAS, scoreNum: '-2'),
    (state: AppMatchState.scoreUP, scoreNum: '-2'),
    (state: AppMatchState.scoreDN, scoreNum: '-2'),
    (state: AppMatchState.dn, scoreNum: ''),
    (state: AppMatchState.dn, scoreNum: ''),
    (state: AppMatchState.dn, scoreNum: ''),
  ];

  static const _strokeOut = ReportScorecardDetailHalfData(
    holeSide: AppScorecardHoleSide.out,
    parList: _parList,
    parTotalText: '36',
    scoreList: _scoreList,
    scoreTotalText: '35',
    puttList: _puttList,
    puttTotalText: '10',
  );

  static const _strokeIn = ReportScorecardDetailHalfData(
    holeSide: AppScorecardHoleSide.in_,
    parList: _parList,
    parTotalText: '36',
    scoreList: _scoreList,
    scoreTotalText: '35',
    puttList: _puttList,
    puttTotalText: '10',
  );

  static const _matchOut = ReportScorecardDetailHalfData(
    holeSide: AppScorecardHoleSide.out,
    parList: _parList,
    parTotalText: '36',
    matchList: _matchList,
    matchTotal: (state: AppMatchState.scoreDN, scoreNum: '7DN'),
  );

  static const _matchIn = ReportScorecardDetailHalfData(
    holeSide: AppScorecardHoleSide.in_,
    parList: _parList,
    parTotalText: '36',
    matchList: _matchList,
    matchTotal: (state: AppMatchState.scoreDN, scoreNum: '7DN'),
  );

  // ── 플레이어 ──

  // 시안 예시 사진이 실제 인물 사진이라 샘플에서는 기본 프로필로 둠 (실제는 서버 이미지)
  static const _ryan = ReportScorecardDetailAvatarData();
  static const _chaeunwoo = ReportScorecardDetailAvatarData();
  static const _noPhoto = ReportScorecardDetailAvatarData();

  static List<ReportScorecardDetailPlayerData> _strokePlayers({
    required List<ReportScorecardDetailHalfData> meHalves,
    required List<ReportScorecardDetailHalfData> otherHalves,
  }) => [
    ReportScorecardDetailPlayerData(
      nameText: '라이언',
      scoreText: '121',
      scoreDiffText: '(+7)',
      avatar: _ryan,
      isMe: true,
      halfList: meHalves,
    ),
    ReportScorecardDetailPlayerData(
      nameText: '내이름은차은우',
      scoreText: '121',
      scoreDiffText: '(+7)',
      avatar: _chaeunwoo,
      halfList: otherHalves,
    ),
    const ReportScorecardDetailPlayerData(
      nameText: '뉴곰아지',
      scoreText: '121',
      scoreDiffText: '(+7)',
      avatar: _noPhoto,
      isExpanded: false,
    ),
  ];

  static const _members = ['김프로24', '아테나예빈kim', '파소리', '정체불명사나이', '통통이', '고담'];

  static const _teamPlayers = [
    ReportScorecardDetailPlayerData(
      nameText: 'Team ACE',
      scoreText: '9DN',
      avatar: ReportScorecardDetailAvatarData(
        teamLogo: ReportScorecardDetailAssets.teamAce,
      ),
      isMe: true,
      memberCountText: '6명',
      memberList: _members,
      halfList: [_matchOut, _matchIn],
    ),
    ReportScorecardDetailPlayerData(
      nameText: 'Team EPIC',
      scoreText: '9DN',
      avatar: ReportScorecardDetailAvatarData(
        teamLogo: ReportScorecardDetailAssets.teamEpic,
      ),
      memberCountText: '6명',
      memberList: _members,
      halfList: [_matchOut, _matchIn],
    ),
    ReportScorecardDetailPlayerData(
      nameText: 'Team BEST',
      scoreText: '9DN',
      avatar: ReportScorecardDetailAvatarData(
        teamLogo: ReportScorecardDetailAssets.teamBest,
      ),
      memberCountText: '6명',
      memberList: _members,
      isExpanded: false,
    ),
  ];

  // ── 랭킹 · 스윙 · 라운드 · 샷 ──

  static const _ranking = [
    ReportScorecardDetailRankingData(
      rankText: '1',
      nameText: '지나태윤',
      scoreText: '68타',
    ),
    ReportScorecardDetailRankingData(
      rankText: '2',
      nameText: '쏭크리스탈',
      scoreText: '68타',
    ),
    ReportScorecardDetailRankingData(
      rankText: '3',
      nameText: '다다제이',
      scoreText: '70타',
    ),
    ReportScorecardDetailRankingData(
      rankText: '4',
      nameText: '밤토리엄늬',
      scoreText: '73타',
    ),
    ReportScorecardDetailRankingData(
      rankText: '5',
      nameText: '청라동버디땅콩',
      scoreText: '74타',
    ),
    ReportScorecardDetailRankingData(
      rankText: '6',
      nameText: '버디땅콩',
      scoreText: '76타',
    ),
    ReportScorecardDetailRankingData(
      rankText: '7',
      nameText: '버디땅콩2',
      scoreText: '76타',
    ),
  ];

  static const _swing = ReportScorecardDetailSwingData(
    titleText: '어프로치',
    valueText: '20.1m',
  );

  // 시안(11-18) 평가: S · B · (집계중) · S · A · C · S
  static const _round = [
    ReportScorecardDetailRoundData(
      labelText: '최대 비거리',
      userValueText: '255.2',
      userUnitText: 'm',
      avgValueText: '250.9',
      avgUnitText: 'm',
      gradeIcon: ReportScorecardDetailAssets.gradeS,
    ),
    ReportScorecardDetailRoundData(
      labelText: '평균 비거리',
      userValueText: '120.2',
      userUnitText: 'm',
      avgValueText: '120.2',
      avgUnitText: 'm',
      gradeIcon: ReportScorecardDetailAssets.gradeB,
    ),
    ReportScorecardDetailRoundData(
      labelText: '페어웨이 안착률',
      userValueText: '56.3',
      userUnitText: '%',
      isPending: true,
    ),
    ReportScorecardDetailRoundData(
      labelText: '그린 적중률',
      userValueText: '120.2',
      userUnitText: '%',
      avgValueText: '120.2',
      avgUnitText: '%',
      gradeIcon: ReportScorecardDetailAssets.gradeS,
    ),
    ReportScorecardDetailRoundData(
      labelText: '파 세이브율',
      userValueText: '120.2',
      userUnitText: '%',
      avgValueText: '120.2',
      avgUnitText: '%',
      gradeIcon: ReportScorecardDetailAssets.gradeA,
    ),
    ReportScorecardDetailRoundData(
      labelText: '샌드 세이브율',
      userValueText: '18.4',
      userUnitText: '%',
      avgValueText: '18.4',
      avgUnitText: '%',
      gradeIcon: ReportScorecardDetailAssets.gradeC,
    ),
    ReportScorecardDetailRoundData(
      labelText: '평균 퍼트수',
      userValueText: '1.2',
      userUnitText: '타',
      avgValueText: '1.2',
      avgUnitText: '타',
      gradeIcon: ReportScorecardDetailAssets.gradeS,
    ),
  ];

  static AppShotRowData _shot(
    String order,
    String club,
    String ballFlight,
    String distance,
    String unit,
    String landing, [
    String player = '',
  ]) => (
    order: order,
    club: club,
    ballFlight: ballFlight,
    distance: distance,
    distanceUnit: unit,
    landing: landing,
    player: player,
  );

  static final _strokeShots = [
    _shot('1st', 'DR', 'Straight', '250.9', 'yd', 'Fairway'),
    _shot('2nd', 'I4', 'Push Hook', '120.2', 'yd', 'O.B'),
    _shot('3rd', '-', '-', '-', '', 'Penalty'),
    _shot('4th', 'I4', 'Pull Slice', '120.2', 'yd', 'Heavy Rough'),
    _shot('5th', 'I7', 'Push', '120.2', 'yd', 'Green Fairway'),
    _shot('6th', 'PT', '-', '18.4', 'yd', 'Green'),
    _shot('7th', 'PT', '-', '18.4', 'yd', 'Hole Cup'),
  ];

  static const _nicole = 'Nicole Mary Kim';

  static final _teamShots = [
    _shot('1st', 'DR', 'Straight', '250.9', 'yd', 'Fairway', 'Kris'),
    _shot('2nd', 'I4', 'Push Hook', '120.2', 'yd', 'O.B', _nicole),
    _shot('3rd', '-', '-', '-', '', 'Penalty', _nicole),
    _shot('4th', 'I4', 'Pull Slice', '120.2', 'yd', 'Heavy Rough', _nicole),
    _shot('5th', 'I7', 'Push', '120.2', 'yd', 'Green Fairway', _nicole),
    _shot('6th', 'PT', '-', '18.4', 'yd', 'Green', _nicole),
  ];

  static ReportScorecardDetailViewData _data({
    required ReportScorecardDetailGameType gameType,
    required String gameModeText,
    required List<ReportScorecardDetailPlayerData> playerList,
    required List<AppShotRowData> shotList,
    bool hasRanking = true,
    String? roundEmptyText,
    bool hasShotPlayer = false,
  }) => ReportScorecardDetailViewData(
    titleText: '스코어카드 상세',
    storeText: '프렌즈 스크린 판교 파미어스몰',
    dateText: '2023.9.17',
    courseText: '롯데스카이힐부여',
    regionText: '전라도',
    outCourseText: '계백장군',
    inCourseText: '의자왕',
    gameType: gameType,
    gameModeText: gameModeText,
    metaList: const ['Q', '마스터', '4명', '18H'],
    playerList: playerList,
    rankingTitleText: hasRanking ? '랭킹보드' : null,
    myRanking: hasRanking
        ? const ReportScorecardDetailRankingData(
            rankText: '99',
            nameText: '김프로24',
            scoreText: '112타',
          )
        : null,
    rankingList: hasRanking ? _ranking : const [],
    swingTitleText: '스윙영상',
    swingList: const [_swing, _swing, _swing],
    roundTitleText: '라운드분석',
    roundList: roundEmptyText == null ? _round : const [],
    roundEmptyText: roundEmptyText,
    holeTitleText: '홀 공략 기록',
    holeOutText: 'OUT',
    holeSide: AppContainerToggleState.left,
    holeInText: 'IN',
    holeNumberText: '1H',
    holeParText: 'Par 4',
    holeDistanceText: '310.0m',
    holeResultText: '3온 2퍼팅',
    shotTitleText: '샷 기록',
    shotList: shotList,
    hasShotPlayer: hasShotPlayer,
  );

  /// stroke_18H (37869:29855) — 전반 · 후반 두 묶음
  static final stroke18H = _data(
    gameType: ReportScorecardDetailGameType.stroke,
    gameModeText: '스트로크',
    playerList: _strokePlayers(
      meHalves: const [_strokeOut, _strokeIn],
      otherHalves: const [_strokeOut, _strokeIn],
    ),
    shotList: _strokeShots,
  );

  /// stroke_9H (37869:30114) — 시안(11-18): 두 사람 모두 한 묶음(1~9)
  static final stroke9H = _data(
    gameType: ReportScorecardDetailGameType.stroke,
    gameModeText: '스트로크',
    playerList: _strokePlayers(
      meHalves: const [_strokeOut],
      otherHalves: const [_strokeOut],
    ),
    shotList: _strokeShots,
  );

  /// team (37869:29993) — 포썸 매치, 랭킹보드 없음 · 라운드분석 안내 · 샷 표 플레이어 열
  static final team = _data(
    gameType: ReportScorecardDetailGameType.match,
    gameModeText: '포썸스트로크',
    playerList: _teamPlayers,
    shotList: _teamShots,
    hasRanking: false,
    roundEmptyText: '18홀 라운드를 완료하지 않은 경우\n라운드 분석을 지원하지 않아요.',
    hasShotPlayer: true,
  );
}
