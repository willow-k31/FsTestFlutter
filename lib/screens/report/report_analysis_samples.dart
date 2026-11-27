import 'package:flutter/painting.dart';

import '../../components/chips/app_chips.dart';
import '../../theme/app_tokens.dart';
import 'report_analysis_view.dart';

/// 기록 분석 시안 예시 값 — Figma 02.0.CategoryHome_Report_Analysis_* (카드 6칸 = 상태 6개)
class ReportAnalysisSamples {
  ReportAnalysisSamples._();

  static const _title = '기록 분석';

  static List<ReportAnalysisSortData> _sortList(String countText) => [
    const ReportAnalysisSortData(
      text: '프렌즈 스크린 Q',
      hasArrow: true,
      isSelected: true,
    ),
    // 시안(11-18): 칩은 제품 ▾ · 횟수 ▾ 두 개만
    ReportAnalysisSortData(text: countText, hasArrow: true, isSelected: true),
  ];

  /// 칩 순서 — 제품 ▾ · 횟수 ▾ (미리보기에서 시트를 여는 칩)
  static const productSortIndex = 0;
  static const countSortIndex = 1;

  static const _statList = [
    ReportAnalysisStatData(valueText: '90', unitText: '타', titleText: '타수'),
    ReportAnalysisStatData(
      valueText: '222.7',
      unitText: 'm',
      titleText: '드라이버 거리',
    ),
    ReportAnalysisStatData(
      valueText: '90.4',
      unitText: '%',
      titleText: '페어웨이 안착률',
    ),
    ReportAnalysisStatData(
      valueText: '60.0',
      unitText: '%',
      titleText: '그린 적중률',
    ),
    ReportAnalysisStatData(
      valueText: '20.9',
      unitText: '%',
      titleText: '파 세이브율',
    ),
    ReportAnalysisStatData(valueText: '2.1', unitText: '타', titleText: '평균 퍼팅'),
  ];

  /// 추이 점 10개 (score · driverDistance — 가로 스크롤)
  static const _pointList10 = [
    ReportAnalysisPointData(valueText: '90', ratio: 0.437),
    ReportAnalysisPointData(valueText: '88', ratio: 0.18),
    ReportAnalysisPointData(valueText: '78', ratio: 0),
    ReportAnalysisPointData(valueText: '92', ratio: 0.306),
    ReportAnalysisPointData(valueText: '117', ratio: 1),
    ReportAnalysisPointData(valueText: '92', ratio: 1),
    ReportAnalysisPointData(valueText: '83', ratio: 0.306),
    ReportAnalysisPointData(valueText: '76', ratio: 0.012),
    ReportAnalysisPointData(valueText: '85', ratio: 0.159),
    ReportAnalysisPointData(valueText: '89', ratio: 0.559),
  ];

  /// 추이 점 5개 (fairway · gir · parSave · putting)
  static const _pointList5 = [
    ReportAnalysisPointData(valueText: '90', ratio: 0.437),
    ReportAnalysisPointData(valueText: '88', ratio: 0.18),
    ReportAnalysisPointData(valueText: '78', ratio: 0),
    ReportAnalysisPointData(valueText: '92', ratio: 0.306),
    ReportAnalysisPointData(valueText: '117', ratio: 1),
  ];

  static const _averageRatio = 0.721;
  static const _date = '2024.2.17';

  static ReportAnalysisSummaryData _summary(
    String title,
    String? badge,
    AppBadgeColor badgeColor,
    String my,
    String peer,
    String unit,
  ) => ReportAnalysisSummaryData(
    titleText: title,
    badgeText: badge,
    badgeColor: badgeColor,
    myLabelText: '나의 평균',
    myValueText: my,
    myUnitText: unit,
    peerLabelText: '동급 평균',
    peerValueText: peer,
    peerUnitText: unit,
  );

  static ReportAnalysisCountData _count(
    String name,
    String value, [
    String? unit,
    Color? dot,
    Color? dotBorder,
  ]) => ReportAnalysisCountData(
    nameText: name,
    valueText: value,
    unitText: unit,
    // 점 색 = 그 줄의 반원 조각 색 (11-27 시안 수정)
    dotColor: dot,
    dotBorderColor: dotBorder,
  );

  /// score (37869:27429)
  static final score = ReportAnalysisViewData(
    titleText: _title,
    sortList: _sortList('최근 10회'),
    statList: _statList,
    selectedStatIndex: 0,
    trendSummary: _summary(
      '평균 타수',
      null,
      AppBadgeColor.brand,
      '90',
      '100',
      '타',
    ),
    trendPointList: _pointList10,
    trendAverageRatio: _averageRatio,
    detail: ReportAnalysisDetailData(
      type: ReportAnalysisDetailType.donut,
      titleText: '스코어 분포',
      dateText: _date,
      donutList: const [
        ReportAnalysisDonutData(
          labelText: '50%',
          ratio: 0.5,
          color: AppRawColors.functionalS2,
        ),
        ReportAnalysisDonutData(
          labelText: '12%',
          ratio: 0.15,
          color: AppRawColors.gray50,
        ),
        ReportAnalysisDonutData(
          labelText: '10%',
          ratio: 0.133,
          color: AppRawColors.functionalS3,
        ),
        ReportAnalysisDonutData(
          labelText: '21%',
          ratio: 0.15,
          color: AppRawColors.functionalS4,
        ),
        ReportAnalysisDonutData(
          labelText: '7%',
          ratio: 0.067,
          color: AppRawColors.gray300,
        ),
      ],
      countList: [
        _count('버디 이하', '1', '회', AppRawColors.functionalS2),
        _count('파', '13', '회', AppRawColors.commonWhite, AppRawColors.gray200),
        _count('보기', '2', '회', AppRawColors.functionalS3),
        _count('더블보기', '2', '회', AppRawColors.functionalS4),
        _count('트리플보기 이상', '0', '회', AppRawColors.gray300),
      ],
    ),
  );

  /// driverDistance (37869:27589)
  static final driverDistance = ReportAnalysisViewData(
    titleText: _title,
    sortList: _sortList('최근 10회'),
    statList: _statList,
    selectedStatIndex: 1,
    trendSummary: _summary(
      '드라이버 거리',
      'Good',
      AppBadgeColor.brand,
      '183.1',
      '171.9',
      'm',
    ),
    trendPointList: _pointList10,
    trendAverageRatio: _averageRatio,
    detail: ReportAnalysisDetailData(
      type: ReportAnalysisDetailType.shot,
      titleText: '드라이버 샷 분석',
      dateText: _date,
      shot: const ReportAnalysisShotData(
        angleText: '15.3',
        angleUnitText: '°',
        myRatio: 0.61,
        referenceRatioList: [0.2, 0.4, 0.81],
      ),
      countList: [_count('나의 발사각', '15.3'), _count('나의 볼스피드', '66.1', 'm/s')],
    ),
  );

  /// fairway (37869:27769)
  static final fairway = ReportAnalysisViewData(
    titleText: _title,
    sortList: _sortList('최근 5회'),
    statList: _statList,
    selectedStatIndex: 2,
    trendSummary: _summary(
      '페어웨이 안착률',
      'Normal',
      AppBadgeColor.grey500,
      '60.9',
      '78.3',
      '%',
    ),
    trendPointList: _pointList5,
    trendAverageRatio: _averageRatio,
    detail: ReportAnalysisDetailData(
      type: ReportAnalysisDetailType.fairway,
      titleText: '안착률 분석',
      dateText: _date,
      zoneList: const [
        ReportAnalysisZoneData(nameText: 'OB', valueText: '10%'),
        ReportAnalysisZoneData(nameText: '벙커', valueText: '10%'),
        ReportAnalysisZoneData(nameText: '러프', valueText: '10%'),
        ReportAnalysisZoneData(nameText: '해저드', valueText: '10%'),
      ],
      countList: [
        _count('페어웨이', '50', '%'),
        _count('벙커', '10', '%'),
        _count('러프', '10', '%'),
        _count('OB', '10', '%'),
        _count('해저드', '10', '%'),
      ],
    ),
  );

  /// gir (37869:27872)
  static final gir = ReportAnalysisViewData(
    titleText: _title,
    sortList: _sortList('최근 5회'),
    statList: _statList,
    selectedStatIndex: 3,
    trendSummary: _summary(
      '그린 적중률',
      'Bad',
      AppBadgeColor.s5,
      '5.2',
      '8.3',
      '%',
    ),
    trendPointList: _pointList5,
    trendAverageRatio: _averageRatio,
    detail: ReportAnalysisDetailData(
      type: ReportAnalysisDetailType.green,
      titleText: '홀컵 적중도',
      dateText: _date,
      zoneList: const [
        ReportAnalysisZoneData(nameText: '10m이내', valueText: '10%'),
        ReportAnalysisZoneData(nameText: '5m이내', valueText: '10%'),
        ReportAnalysisZoneData(nameText: '3m이내', valueText: '10%'),
      ],
      countList: [
        _count('3m 이내', '50', '%'),
        _count('5m 이내', '10', '%'),
        _count('10m 이내', '10', '%'),
      ],
    ),
  );

  /// parSave (37869:27948) — 시트 바탕 화면도 이 값
  static final parSave = ReportAnalysisViewData(
    titleText: _title,
    sortList: _sortList('최근 5회'),
    statList: _statList,
    selectedStatIndex: 4,
    trendSummary: _summary(
      '파 세이브율',
      'Normal',
      AppBadgeColor.grey500,
      '20.5',
      '21.3',
      '%',
    ),
    trendPointList: _pointList5,
    trendAverageRatio: _averageRatio,
    detail: ReportAnalysisDetailData(
      type: ReportAnalysisDetailType.summary,
      summary: _summary(
        '샌드 세이브율',
        'Good',
        AppBadgeColor.brand,
        '50.5',
        '48.3',
        '%',
      ),
      countList: [_count('시도 횟수', '9', '회'), _count('성공 횟수', '5', '회')],
    ),
  );

  /// putting (37869:28163)
  static final putting = ReportAnalysisViewData(
    titleText: _title,
    sortList: _sortList('최근 5회'),
    statList: _statList,
    selectedStatIndex: 5,
    trendSummary: _summary(
      '평균 퍼팅',
      'Good',
      AppBadgeColor.brand,
      '2.1',
      '2.3',
      '타',
    ),
    trendPointList: _pointList5,
    trendAverageRatio: _averageRatio,
    detail: ReportAnalysisDetailData(
      type: ReportAnalysisDetailType.donut,
      titleText: '퍼트 정확도',
      dateText: _date,
      donutList: const [
        ReportAnalysisDonutData(
          labelText: '1퍼트',
          ratio: 0.5,
          color: AppRawColors.primaryGreen600,
          labelColor: AppColors.contentsWhite,
        ),
        ReportAnalysisDonutData(
          labelText: '2퍼트',
          ratio: 0.167,
          color: AppRawColors.primaryGreen400,
        ),
        ReportAnalysisDonutData(
          labelText: '3퍼트\n이상',
          ratio: 0.333,
          color: AppRawColors.primaryGreen300,
        ),
      ],
      countList: [
        _count('1퍼트', '9', '회', AppRawColors.primaryGreen600),
        _count('2퍼트', '2', '회', AppRawColors.primaryGreen400),
        _count('3퍼트 이상', '7', '회', AppRawColors.primaryGreen300),
      ],
    ),
  );

  /// 카드 순서대로 (기록 카드를 누르면 이 순서의 값으로 바뀜)
  static final tabList = [
    score,
    driverDistance,
    fairway,
    gir,
    parSave,
    putting,
  ];

  /// 상태 이름 (카드 순서)
  static const tabNames = [
    'score',
    'driverDistance',
    'fairway',
    'gir',
    'parSave',
    'putting',
  ];
}
