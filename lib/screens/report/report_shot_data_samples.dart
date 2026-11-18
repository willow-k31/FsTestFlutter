import 'report_home_option_sheet.dart' show ReportHomeOptionData;
import 'report_shot_data_compare_view.dart';
import 'report_shot_data_option_sheet.dart';
import 'report_shot_data_records_view.dart';

/// 샷 데이터 시안 예시 값 — Figma 02.0.CategoryHome_Report_ShotData_*
class ReportShotDataSamples {
  ReportShotDataSamples._();

  static const _titleText = '드라이버 샷 데이터';
  static const _tabList = ['내기록', '평균기록 비교'];

  // ── 내기록 (37869:25642) ──

  static const _straight = ReportShotDataColumnData(
    titleText: '스트레이트',
    valueList: [
      '194.4',
      '60.7',
      '27.4',
      '14.5',
      '-1.5',
      '1534',
      '-900',
      '210.3',
    ],
  );

  /// 내기록 (37869:25642) — 구질 5열 (넘치는 열은 가로 스크롤)
  static const records = ReportShotDataRecordsViewData(
    titleText: _titleText,
    tabList: _tabList,
    categoryTitleText: '구질',
    rowList: [
      ReportShotDataRowData(nameText: '비거리', unitText: '(m)'),
      ReportShotDataRowData(nameText: '캐리', unitText: '(m)'),
      ReportShotDataRowData(nameText: '볼스피드', unitText: '(m/s)'),
      ReportShotDataRowData(nameText: '최고높이', unitText: '(m)'),
      ReportShotDataRowData(nameText: '발사각', unitText: '(°)'),
      ReportShotDataRowData(nameText: '방향각', unitText: '(°)'),
      ReportShotDataRowData(nameText: '백스핀', unitText: '(rpm)'),
      ReportShotDataRowData(nameText: '사이드스핀', unitText: '(rpm)'),
    ],
    columnList: [
      _straight,
      ReportShotDataColumnData(
        titleText: '푸시 슬라이스',
        valueList: [
          '42.7',
          '26.7',
          '3.2',
          '11.7',
          '-4.3',
          '2839',
          '-1002',
          '215.6',
        ],
      ),
      ReportShotDataColumnData(
        titleText: '페이드',
        valueList: [
          '194.4',
          '60.7',
          '27.4',
          '14.5',
          '3.4',
          '1534',
          '-900',
          '93.4',
        ],
      ),
      _straight,
      _straight,
    ],
  );

  // ── 평균기록 비교 ──

  static const _statList = [
    ReportShotDataCompareStatData(
      myValueText: '192.4',
      myUnitText: 'm',
      nameText: '비거리',
      compareText: '평균보다 +2.0',
      otherValueText: '192.4',
      otherUnitText: 'm',
    ),
    ReportShotDataCompareStatData(
      myValueText: '27.9',
      myUnitText: 'm/s',
      nameText: '볼스피드',
      compareText: '평균보다 -0.6',
      isBetter: false,
      otherValueText: '56.8',
      otherUnitText: 'm/s',
    ),
    ReportShotDataCompareStatData(
      myValueText: '14.3',
      myUnitText: '°',
      nameText: '발사각',
      compareText: '평균보다 -22',
      isBetter: false,
      otherValueText: '13.6',
      otherUnitText: '°',
    ),
    ReportShotDataCompareStatData(
      myValueText: '3654',
      myUnitText: 'rpm',
      nameText: '백스핀',
      compareText: '평균보다 -120',
      isBetter: false,
      otherValueText: '3500',
      otherUnitText: 'rpm',
    ),
  ];

  /// 평균기록 비교 (37869:25771) — 비교 상대 '초보 플레이어'
  static const compare = ReportShotDataCompareViewData(
    titleText: _titleText,
    tabList: _tabList,
    myImage: null, // 시안 예시 사진은 실제 인물 사진이라 기본 프로필로 둠
    myNameText: '수내이덕화',
    vsText: 'VS',
    compareNameText: '초보 플레이어',
    statList: _statList,
  );

  /// 평균기록 비교 (37869:25771) — 긴 이름 '더블보기 플레이어' (시트 시안 아래 화면도 이것)
  static const compare2 = ReportShotDataCompareViewData(
    titleText: _titleText,
    tabList: _tabList,
    myImage: null, // 시안 예시 사진은 실제 인물 사진이라 기본 프로필로 둠
    myNameText: '수내이덕화',
    vsText: 'VS',
    compareNameText: '더블보기 플레이어',
    statList: _statList,
  );

  // ── 시트 ──

  static const _levelList = [
    '초보',
    '더블보기 플레이어',
    '백돌이',
    '보기 플레이어',
    '싱글 플레이어',
    'PGA 선수급',
  ];

  static const _clubList = [
    '드라이버',
    '3번 우드',
    '5번 우드',
    '7번 우드',
    '3번 하이브리드',
    '4번 하이브리드',
    '5번 하이브리드',
    '7번 하이브리드',
    'LW',
  ];

  /// 등급 고르기 (37869:25891) — 시안(11-18): 라디오 · 첫 줄 선택
  static final levelSheet = ReportShotDataOptionSheetData(
    optionList: [
      for (var i = 0; i < _levelList.length; i++)
        ReportHomeOptionData(text: _levelList[i], isChecked: i == 0),
    ],
  );

  /// 클럽 고르기 (37869:25960) — 시안(11-18): 라디오 · 첫 줄 선택
  static final clubSheet = ReportShotDataOptionSheetData(
    titleText: '클럽',
    optionList: [
      for (var i = 0; i < _clubList.length; i++)
        ReportHomeOptionData(text: _clubList[i], isChecked: i == 0),
    ],
  );
}
