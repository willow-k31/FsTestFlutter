import '../../theme/app_tokens.dart';
import '../../view_state.dart';
import 'report_analysis_view.dart';
import 'report_club_stats_option_sheet.dart';
import 'report_club_stats_view.dart';
import 'report_home_option_sheet.dart';

/// 클럽별 통계 시안 예시 값 — Figma 02.0.CategoryHome_Report_Club_stats_*
/// (기록 카드 8칸 = 상태 8개, 그래프 숫자는 시안에서 모든 상태가 같음)
class ReportClubStatsSamples {
  ReportClubStatsSamples._();

  static const _title = '클럽 측정';
  static const _tabList = ['기록', '클럽별 통계'];
  static const _average = '누적 14회 평균';

  // 시안(11-18): 칩은 클럽 ▾ · 횟수 ▾ 두 개만
  static const _sortList = [
    ReportAnalysisSortData(text: '드라이버', hasArrow: true, isSelected: true),
    ReportAnalysisSortData(text: '최근 5회', hasArrow: true, isSelected: true),
  ];

  /// 칩 순서 — 클럽 ▾ · 횟수 ▾ (미리보기에서 시트를 여는 칩)
  static const clubSortIndex = 0;
  static const countSortIndex = 1;

  static const _statList = [
    ReportAnalysisStatData(valueText: '220.2', unitText: 'm', titleText: '비거리'),
    ReportAnalysisStatData(valueText: '205.2', unitText: 'm', titleText: '캐리'),
    ReportAnalysisStatData(
      valueText: '59.6',
      unitText: 'm/s',
      titleText: '볼스피드',
    ),
    ReportAnalysisStatData(valueText: '22.2', unitText: 'm', titleText: '최고높이'),
    ReportAnalysisStatData(valueText: '13.5', unitText: '°', titleText: '발사각'),
    ReportAnalysisStatData(valueText: '10.2', unitText: '°', titleText: '방향각'),
    ReportAnalysisStatData(
      valueText: '3536',
      unitText: 'rpm',
      titleText: '백스핀',
    ),
    ReportAnalysisStatData(
      valueText: '1022',
      unitText: 'rpm',
      titleText: '사이드스핀',
    ),
  ];

  /// 타겟안착률 꺾은선 (높이는 시안 점 위치에서 잰 값)
  static const _pointList = [
    ReportClubStatsPointData(valueText: '30%', ratio: 0.25),
    ReportClubStatsPointData(valueText: '0%', ratio: 0, badgeText: '최소'),
    ReportClubStatsPointData(valueText: '25%', ratio: 0.234),
    ReportClubStatsPointData(valueText: '20%', ratio: 0.203),
    ReportClubStatsPointData(valueText: '35%', ratio: 0.375),
    ReportClubStatsPointData(valueText: '10%', ratio: 0.141),
    ReportClubStatsPointData(
      valueText: '100%',
      ratio: 1,
      badgeText: '최고',
      isHighlighted: true,
    ),
  ];

  /// 첫 점 왼쪽 화면 밖에서 들어오는 선 높이 (시안 Path 3 시작점)
  static const _previousRatio = 0.434;

  /// 막대 (숫자 · 날짜 · 높이 — 가장 큰 막대 124 기준)
  static const _barValues = [
    ('216.1m', 0.911, '12.1', null, false),
    ('156.1m', 0.597, '12.2', null, false),
    ('96.1m', 0.484, '12.17', '최소', false),
    ('98.7m', 0.484, '1.8', null, false),
    ('271.1m', 1.0, '1.21', '최고', true),
    ('250.9m', 0.847, '2.1', null, false),
    ('96.3m', 0.484, '2.12', null, false),
  ];

  /// 막대 색 — [secondIndexes] 순서는 두 번째 범례 색(score/birdie)
  static List<ReportClubStatsBarData> _barList([
    Set<int> secondIndexes = const {},
  ]) => [
    for (var i = 0; i < _barValues.length; i++)
      ReportClubStatsBarData(
        valueText: _barValues[i].$1,
        ratio: _barValues[i].$2,
        dateText: _barValues[i].$3,
        badgeText: _barValues[i].$4,
        isHighlighted: _barValues[i].$5,
        color: secondIndexes.contains(i)
            ? AppColors.scoreBirdie
            : AppColors.contentsBrandDisabled,
      ),
  ];

  static const _target = ReportClubStatsLegendData(
    text: '타겟안착률',
    color: AppColors.contentsTertiary,
  );

  /// 범례 하나 (막대 한 가지 색)
  static List<ReportClubStatsLegendData> _legend1(String text) => [
    ReportClubStatsLegendData(text: text, color: AppColors.contentsBrand),
    _target,
  ];

  /// 범례 둘 (막대 두 가지 색) — 두 번째 색은 Figma functional/s1
  /// 토큰 대기: 그래프 두 번째 색 functional/s1 #FF9D88 (값이 같은 score/eagle 로 대신)
  static List<ReportClubStatsLegendData> _legend2(String a, String b) => [
    ReportClubStatsLegendData(text: a, color: AppColors.contentsBrand),
    ReportClubStatsLegendData(text: b, color: AppColors.scoreEagle),
    _target,
  ];

  /// 두 가지 색 막대 순서 (방향각 · 백스핀 · 사이드스핀 · 빈 상태)
  static const _secondA = {1, 3, 6};

  /// 두 가지 색 막대 순서 (발사각)
  static const _secondB = {2, 3};

  static ReportClubStatsViewData _tab(
    int index,
    List<ReportClubStatsLegendData> legend, [
    Set<int> secondIndexes = const {},
  ]) => ReportClubStatsViewData(
    titleText: _title,
    tabList: _tabList,
    sortList: _sortList,
    statList: _statList,
    selectedStatIndex: index,
    averageText: _average,
    legendList: legend,
    pointList: _pointList,
    previousPointRatio: _previousRatio,
    barList: _barList(secondIndexes),
  );

  /// distance (37869:26032)
  static final distance = _tab(0, _legend1('비거리'));

  /// carry (37869:26131)
  static final carry = _tab(1, _legend1('캐리'));

  /// ballSpeed (37869:26230)
  static final ballSpeed = _tab(2, _legend1('스피드'));

  /// maxHeight (37869:26329)
  static final maxHeight = _tab(3, _legend1('높이'));

  /// launchAngle (37869:26428)
  static final launchAngle = _tab(4, _legend2('상향', '하향'), _secondB);

  /// directionAngle (37869:26530)
  static final directionAngle = _tab(5, _legend2('왼쪽', '오른쪽'), _secondA);

  /// backspin (37869:26632)
  static final backspin = _tab(6, _legend2('증가', '감소'), _secondA);

  /// sidespin (37869:26734) — 시트 바탕 화면도 이 값
  static final sidespin = _tab(7, _legend2('왼쪽', '오른쪽'), _secondA);

  /// empty (37869:27060) — 안내 + 예시 데이터 흐리게
  /// 시안: 범례는 비거리 하나인데 막대는 두 가지 색 (시안 확인)
  static final empty = ReportClubStatsViewData(
    viewState: ViewState.empty,
    titleText: _title,
    tabList: _tabList,
    emptyTitleText: '클럽 측정을 하면\n자세한 샷 정보를 확인할 수 있어요.',
    emptyText: '아래 데이터는 가상 스코어입니다.',
    sortList: _sortList,
    statList: _statList,
    selectedStatIndex: 0,
    averageText: _average,
    legendList: _legend1('비거리'),
    pointList: _pointList,
    previousPointRatio: _previousRatio,
    barList: _barList(_secondA),
  );

  /// 카드 순서대로 (기록 카드를 누르면 이 순서의 값으로 바뀜)
  static final tabList = [
    distance,
    carry,
    ballSpeed,
    maxHeight,
    launchAngle,
    directionAngle,
    backspin,
    sidespin,
  ];

  /// 상태 이름 (카드 순서)
  static const tabNames = [
    'distance',
    'carry',
    'ballSpeed',
    'maxHeight',
    'launchAngle',
    'directionAngle',
    'backspin',
    'sidespin',
  ];

  /// 횟수 선택 시트 (37869:26836) — 시안(11-18): 라디오 · 첫 줄 선택
  static const countSheet = ReportClubStatsOptionSheetData(
    optionList: [
      ReportHomeOptionData(text: '최근 1회', isChecked: true),
      ReportHomeOptionData(text: '최근 5회'),
      ReportHomeOptionData(text: '최근 10회'),
      ReportHomeOptionData(text: '최근 20회'),
      ReportHomeOptionData(text: '최근 30회'),
    ],
  );

  /// 클럽 선택 시트 (37869:26946) — 시안(11-18): 라디오 · 첫 줄 선택
  static const clubSheet = ReportClubStatsOptionSheetData(
    optionList: [
      ReportHomeOptionData(text: '드라이버', isChecked: true),
      ReportHomeOptionData(text: '우드'),
      ReportHomeOptionData(text: '하이브리드'),
      ReportHomeOptionData(text: '아이언'),
      ReportHomeOptionData(text: '웨지'),
      ReportHomeOptionData(text: 'PW'),
      ReportHomeOptionData(text: 'SW'),
      ReportHomeOptionData(text: 'AW'),
      ReportHomeOptionData(text: 'LW'),
    ],
  );
}
