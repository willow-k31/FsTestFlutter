import '../../view_state.dart';
import 'contents/report_scorecard_best_card.dart';
import 'contents/report_screen_list_item.dart';
import 'report_assets.dart';
import 'report_scorecard_assets.dart';
import 'report_scorecard_filter_sheet.dart';
import 'report_scorecard_list_view.dart';

/// 스코어카드 목록 시안 예시 값 (Figma 02.0.CategoryHome_Report_Scorecard_list 그대로)
class ReportScorecardSamples {
  ReportScorecardSamples._();

  static const _best70 = ReportScorecardBestCardData(
    scoreText: '70',
    unitText: '타',
    courseText: '소피아그린',
    dateText: '2023.12.18',
    gameMode: ReportGameMode.multi,
    hasHoleInOne: true,
    hasEagle: true,
    hasCondor: true,
    hasAlbatross: true,
  );

  static const _best98Long = ReportScorecardBestCardData(
    scoreText: '98',
    unitText: '타',
    courseText: '소피아그린소피아그린소피아그린소피아그린소피아그린',
    dateText: '2023.12.18',
    gameMode: ReportGameMode.challenge,
    hasCondor: true,
    hasAlbatross: true,
  );

  static const _best98 = ReportScorecardBestCardData(
    scoreText: '98',
    unitText: '타',
    courseText: '소피아그린',
    dateText: '2023.12.18',
    gameMode: ReportGameMode.challenge,
    hasHoleInOne: true,
    hasEagle: true,
    hasCondor: true,
    hasAlbatross: true,
  );

  /// best1 시안 카드 — 배지 이글 · 콘도르 · 알바트로스 (37869:28419)
  static const _best98Best1 = ReportScorecardBestCardData(
    scoreText: '98',
    unitText: '타',
    courseText: '소피아그린',
    dateText: '2023.12.18',
    gameMode: ReportGameMode.challenge,
    hasEagle: true,
    hasCondor: true,
    hasAlbatross: true,
  );

  /// empty 시안 가상 카드 — 배지 콘도르 · 알바트로스 (37869:28456)
  static const _best98Empty = ReportScorecardBestCardData(
    scoreText: '98',
    unitText: '타',
    courseText: '소피아그린',
    dateText: '2023.12.18',
    gameMode: ReportGameMode.challenge,
    hasCondor: true,
    hasAlbatross: true,
  );

  /// 줄 하나 — 시안(11-18): 줄마다 경기 방식 아이콘 · 배지 조합이 다름
  static ReportScreenListItemData _row(
    String date,
    String players,
    String course,
    String score,
    ReportGameMode mode, {
    bool holeInOne = true,
    bool eagle = true,
    bool condor = true,
    bool albatross = true,
    bool dimmed = false,
  }) => ReportScreenListItemData(
    dateText: date,
    badgeText: 'Q',
    gameMode: mode,
    playerCountText: players,
    holeText: '18H',
    courseText: course,
    scoreText: score,
    isScoreDimmed: dimmed,
    hasHoleInOne: holeInOne,
    hasEagle: eagle,
    hasCondor: condor,
    hasAlbatross: albatross,
  );

  static final _monthList = [
    ReportScorecardMonthData(
      monthText: '2023년 12월',
      scorecardList: [
        _row(
          '12월 18일',
          '3명',
          '소피아그린CC',
          '98',
          ReportGameMode.foursome,
          holeInOne: false,
        ),
        _row(
          '12월 18일',
          '4명',
          '서산수',
          '98',
          ReportGameMode.stroke,
          holeInOne: false,
          eagle: false,
        ),
        _row(
          '12월 18일',
          '4명',
          '스크린디자인그룹 12월 신페리오 스크린디자인그룹 12월 신페리오',
          '52',
          ReportGameMode.foursome,
          dimmed: true,
        ),
      ],
    ),
    ReportScorecardMonthData(
      monthText: '2023년 10월',
      scorecardList: [
        _row('10월 50일', '3명', '미션힐드 - 라바필드', '81', ReportGameMode.competition),
        _row(
          '10월 8일',
          '2명',
          '드비치',
          '79',
          ReportGameMode.multi,
          albatross: false,
        ),
      ],
    ),
    ReportScorecardMonthData(
      monthText: '2023년 9월',
      scorecardList: [
        _row('9월 18일', '4명', '세라지오', '98', ReportGameMode.foursome),
        _row('9월 17일', '4명', '루트52', '98', ReportGameMode.challenge),
      ],
    ),
  ];

  static const _sortList = [
    ReportScorecardSortData(text: '유형', hasArrow: true),
    ReportScorecardSortData(text: '제품', hasArrow: true),
    ReportScorecardSortData(text: '18홀'),
    ReportScorecardSortData(text: '9홀'),
  ];

  static ReportScorecardListViewData _list({
    required List<ReportScorecardBestCardData> bestList,
    String? bestSubText,
    ViewState viewState = ViewState.loaded,
  }) => ReportScorecardListViewData(
    titleText: '스코어카드',
    adImage: ReportScorecardAssets.adBannerSample,
    adCount: 3,
    bestTitleText: '베스트 스코어',
    bestCountText: '3회',
    bestSubText: bestSubText,
    bestList: bestList,
    allTitleText: '전체',
    allCountText: '3회',
    sortList: _sortList,
    monthList: _monthList,
    emptyText: '라운드 기록이 없어요.',
    viewState: viewState,
  );

  /// default — 베스트 3장 (37869:28288)
  static final list = _list(bestList: const [_best70, _best98Long, _best98]);

  /// best1 — 베스트 1장 (37869:28419)
  static final listBest1 = _list(bestList: const [_best98Best1]);

  /// empty — 가상 베스트 1장 + 안내 · 전체 목록 없음 (37869:28456)
  static final listEmpty = _list(
    bestList: const [_best98Empty],
    bestSubText: '아래 데이터는 가상 스코어입니다.',
    viewState: ViewState.empty,
  );

  /// 유형 시트 (37869:28327) — 시안(11-18): 라디오 · 첫 줄 선택
  static const typeSheet = ReportScorecardFilterSheetData(
    titleText: '유형',
    optionList: ['전체', '스트로크', '대회', '포섬/포볼', '멀티플레이', '챌린지'],
    checkedList: [true, false, false, false, false, false],
  );

  /// 제품 시트 (37869:28374) — 시안(11-18): 라디오 · 첫 줄 선택
  static const productSheet = ReportScorecardFilterSheetData(
    titleText: '제품',
    optionList: ['전체', 'Q', 'T2', 'FA'],
    checkedList: [true, false, false, false],
  );
}
