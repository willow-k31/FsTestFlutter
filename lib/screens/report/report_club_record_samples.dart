import '../../view_state.dart';
import 'contents/report_club_record_item.dart';
import 'report_club_record_assets.dart';
import 'report_club_record_view.dart';

/// 클럽 측정 기록 시안 예시 값 — Figma 02.0.CategoryHome_Report_Club_record
/// (37869:25597 · empty 37869:25619)
class ReportClubRecordSamples {
  ReportClubRecordSamples._();

  static const _tabList = ['기록', '클럽별 통계'];

  static const _iron7 = ReportClubRecordItemData(
    dateText: '12월 10일',
    averageText: '5구 평균',
    clubText: '7번 아이언',
    valueText: '110.9m',
    // 시안(11-18): 첫 줄 등급 B (회색)
    gradeIcon: ReportClubRecordAssets.gradeB,
  );

  static const _iron9 = ReportClubRecordItemData(
    dateText: '12월 10일',
    averageText: '6구 평균',
    clubText: '9번 아이언',
    valueText: '95.5m',
    gradeIcon: ReportClubRecordAssets.gradeS,
  );

  static const _driver = ReportClubRecordItemData(
    dateText: '12월 10일',
    averageText: '5구 평균',
    clubText: '드라이버',
    valueText: '175.5m',
    gradeIcon: ReportClubRecordAssets.gradeS,
  );

  // 시안: 묶음 개수는 모두 '3회' (줄이 2개인 묶음도)
  static const _groupList = [
    ReportClubRecordGroupData(
      dateText: '2023년 12월',
      countText: '3',
      unitText: '회',
      itemList: [_iron7, _iron9, _driver],
    ),
    ReportClubRecordGroupData(
      dateText: '2023년 10월',
      countText: '3',
      unitText: '회',
      itemList: [_driver, _driver],
    ),
    ReportClubRecordGroupData(
      dateText: '2023년 9월',
      countText: '3',
      unitText: '회',
      itemList: [_driver, _driver],
    ),
  ];

  /// 기본 (37869:25597)
  static const record = ReportClubRecordViewData(
    titleText: '클럽 측정',
    tabList: _tabList,
    groupList: _groupList,
  );

  /// 빈 상태 (37869:25619) — 안내 + 가상 데이터 흐리게
  static const empty = ReportClubRecordViewData(
    viewState: ViewState.empty,
    titleText: '클럽 측정',
    tabList: _tabList,
    emptyTitleText: '클럽 측정을 하면\n자세한 샷 정보를 확인할 수 있어요.',
    emptySubText: '아래 데이터는 가상 스코어입니다.',
    groupList: _groupList,
  );
}
