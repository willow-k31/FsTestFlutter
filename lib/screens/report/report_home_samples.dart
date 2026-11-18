import '../../components/chips/app_chips.dart';
import '../../view_state.dart';
import 'contents/report_screen_list_item.dart';
import 'report_assets.dart';
import 'report_home_assets.dart';
import 'report_home_data_info_sheet.dart';
import 'report_home_option_sheet.dart';
import 'report_home_view.dart';

/// 리포트 홈 시안 예시 값 — Figma 02.0.CategoryHome_Report_Screen (37869:29290 · empty 37869:28478)
class ReportHomeSamples {
  ReportHomeSamples._();

  static const _scorecard1 = ReportScreenListItemData(
    dateText: '12월 18일',
    badgeText: 'Q',
    gameMode: ReportGameMode.foursome,
    playerCountText: '3명',
    holeText: '18H',
    courseText: '소피아그린CC',
    scoreText: '98',
    hasHoleInOne: true,
  );

  static const _scorecardList = [
    _scorecard1,
    ReportScreenListItemData(
      dateText: '12월 18일',
      badgeText: 'Q',
      gameMode: ReportGameMode.stroke,
      playerCountText: '4명',
      holeText: '18H',
      courseText: '소피아그린소피아그린소피아소피아그린소피아그린소피아소피아그린소피아그린소피아',
      scoreText: '98',
      hasHoleInOne: true,
      hasEagle: true,
      hasCondor: true,
    ),
    ReportScreenListItemData(
      dateText: '12월 18일',
      badgeText: 'Q',
      gameMode: ReportGameMode.stroke,
      playerCountText: '3명',
      holeText: '18H',
      courseText: '블루원용인',
      scoreText: '98',
      // 시안(11-18): 점수 회색 (의미 확인 필요)
      isScoreDimmed: true,
      hasHoleInOne: true,
    ),
  ];

  static const _sortList = [
    ReportHomeSortData(text: 'Q', hasArrow: true),
    ReportHomeSortData(text: '필터', hasArrow: true),
  ];

  /// 그래프 모양 — 시안 Path 5(나) · Path 4(동급 평균)의 꼭짓점을 바깥 원 비율로 옮김
  static const _myRatioList = [0.6, 1.0, 0.8, 0.2, 1.0];
  static const _averageRatioList = [0.8, 1.0, 0.6, 1.0, 0.6];

  static const _radarLabelList = [
    ('드라이버 거리', '112.7', 'm'),
    ('샌드\n세이브율', '50.5', '%'),
    ('퍼팅', '2.1', '타'),
    ('그린 적중률', '25.2', '%'),
    ('페어웨이\n안착률', '60.9', '%'),
  ];

  static List<ReportHomeRadarData> _radarList({required bool hasValue}) => [
    for (var i = 0; i < _radarLabelList.length; i++)
      ReportHomeRadarData(
        labelText: _radarLabelList[i].$1,
        valueText: hasValue ? _radarLabelList[i].$2 : null,
        unitText: hasValue ? _radarLabelList[i].$3 : null,
        myRatio: _myRatioList[i],
        averageRatio: _averageRatioList[i],
      ),
  ];

  static const _analysisList = [
    ReportHomeAnalysisItemData(
      nameText: '평균 타수',
      valueText: '90',
      unitText: '타',
    ),
    ReportHomeAnalysisItemData(
      nameText: '드라이버 거리',
      valueText: '112.7',
      unitText: 'm',
      badgeText: 'Bad',
    ),
    ReportHomeAnalysisItemData(
      nameText: '페어웨이 안착률',
      valueText: '60.9',
      unitText: '%',
      badgeText: 'Good',
      badgeColor: AppBadgeColor.brand,
    ),
    ReportHomeAnalysisItemData(
      nameText: '그린 적중률',
      valueText: '25.2',
      unitText: '%',
      badgeText: 'Normal',
      badgeColor: AppBadgeColor.grey500,
    ),
    ReportHomeAnalysisItemData(
      nameText: '파 세이브율',
      valueText: '20.5',
      unitText: '%',
      badgeText: 'Good',
      badgeColor: AppBadgeColor.brand,
    ),
    ReportHomeAnalysisItemData(
      nameText: '평균 퍼팅',
      valueText: '2.1',
      unitText: '타',
      badgeText: 'Good',
      badgeColor: AppBadgeColor.brand,
    ),
  ];

  /// default (37869:29290)
  static final home = ReportHomeViewData(
    tabList: const ['스크린', '트레이닝'],
    handicapTitleText: '나의 핸디',
    productText: 'Friends Screen Q',
    handicapSignText: '-',
    handicapText: '7.1',
    statList: const [
      ReportHomeStatData(
        titleText: '최대 비거리',
        valueText: '239.2',
        unitText: 'm',
      ),
      ReportHomeStatData(titleText: '최소 퍼팅수', valueText: '11', unitText: '타'),
      ReportHomeStatData(titleText: '최저 타수', valueText: '79', unitText: '타'),
    ],
    characterImage: ReportHomeAssets.character,
    adImage: ReportHomeAssets.adBanner,
    adCount: 3,
    scorecardTitleText: '스코어카드',
    scorecardCountText: '3회',
    scorecardList: _scorecardList,
    allViewText: '전체보기',
    analysisTitleText: '기록분석',
    sortList: _sortList,
    radarList: _radarList(hasValue: true),
    legendMeText: '나',
    legendAverageText: '동급 평균',
    analysisList: _analysisList,
  );

  /// empty (37869:28478) — 기록이 부족해 가상 데이터를 흐리게 보여 줌
  static final empty = ReportHomeViewData(
    viewState: ViewState.empty,
    tabList: const ['스크린', '트레이닝'],
    handicapTitleText: '나의 핸디',
    productText: 'Friends Screen Q',
    handicapText: '0.0',
    statList: const [
      ReportHomeStatData(titleText: '최대 비거리', valueText: '-', unitText: 'm'),
      ReportHomeStatData(titleText: '최소 퍼팅수', valueText: '-', unitText: '타'),
      ReportHomeStatData(titleText: '최저 타수', valueText: '-', unitText: '타'),
    ],
    characterImage: ReportHomeAssets.character,
    adImage: ReportHomeAssets.adBanner,
    adCount: 3,
    scorecardTitleText: '스코어카드',
    scorecardCountText: '3회',
    scorecardSubText: '아래 데이터는 가상 스코어입니다.',
    scorecardList: const [_scorecard1],
    allViewText: '전체보기',
    analysisTitleText: '기록분석',
    analysisSubText: '아래 데이터는 가상 스코어입니다.',
    sortList: _sortList,
    radarList: _radarList(hasValue: false),
    legendMeText: '나',
    legendAverageText: '동급 평균',
    analysisList: _analysisList,
  );

  /// sheetProduct (37869:29406) — 시안(11-18): 라디오 · 첫 줄 선택
  static const productSheet = ReportHomeOptionSheetData(
    titleText: '제품 선택',
    optionList: [
      ReportHomeOptionData(text: '프렌즈 스크린 Q', isChecked: true),
      ReportHomeOptionData(text: '프렌즈 스크린 T2'),
    ],
  );

  /// sheetCount (37869:29527) — 시안(11-18): 라디오 · 첫 줄 선택
  static const countSheet = ReportHomeOptionSheetData(
    titleText: '횟수 선택',
    optionList: [
      ReportHomeOptionData(text: '최근 5회', isChecked: true),
      ReportHomeOptionData(text: '최근 10회'),
      ReportHomeOptionData(text: '최근 20회'),
    ],
  );

  static const _dataInfo = ReportHomeDataInfoData(
    titleText: 'Friends Screen Q, T2',
    descriptionList: [
      '비기너를 제외한 18홀 스트로크를 5경기 이상',
      '진행 시, 기록 분석 데이터를 확인 할 수 있습니다.',
    ],
  );

  /// sheetDataInfo (37869:29649) — 시안(11-18): 묶음 1개
  static const dataInfoSheet = ReportHomeDataInfoSheetData(
    titleText: '데이터 집계',
    infoList: [_dataInfo],
  );
}
