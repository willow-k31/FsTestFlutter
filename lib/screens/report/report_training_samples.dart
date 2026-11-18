import '../../view_state.dart';
import 'contents/report_training_list_item.dart';
import 'report_training_assets.dart';
import 'report_training_view.dart';

/// 리포트 트레이닝 시안 예시 값 — Figma 02.0.CategoryHome_Report_Training (37869:29772 · empty 37869:29814)
class ReportTrainingSamples {
  ReportTrainingSamples._();

  static const _tabList = ['스크린', '트레이닝'];

  static const _swing = ReportTrainingSwingData(
    titleText: '어프로치',
    valueText: '20.1m',
  );

  static const _swingList = [_swing, _swing, _swing];

  static const _clubList = [
    ReportTrainingListItemData(
      dateText: '12월 10일',
      averageText: '5구 평균',
      clubText: '6번 아이언',
      valueText: '130.5m',
      gradeIcon: ReportTrainingAssets.gradeS,
    ),
    ReportTrainingListItemData(
      dateText: '12월 10일',
      averageText: '10구 평균',
      clubText: '3번 우드',
      valueText: '168.5m',
      gradeIcon: ReportTrainingAssets.gradeS,
    ),
  ];

  static const _virtualText = '아래 데이터는 가상 스코어입니다.';

  /// 기본 (37869:29772)
  static const training = ReportTrainingViewData(
    tabList: _tabList,
    recentClubTitleText: '최근 연습한 클럽',
    clubNameText: '드라이버',
    clubValueText: '275.5m',
    clubGradeIcon: ReportTrainingAssets.gradeS,
    clubImage: ReportTrainingAssets.clubDriver,
    clubReflectionImage: ReportTrainingAssets.clubDriverReflection,
    statList: [
      ReportTrainingStatData(
        titleText: '누적 연습 시간',
        valueText: '10,290',
        unitText: '분',
      ),
      ReportTrainingStatData(
        titleText: '누적 연습 볼 수',
        valueText: '211,118',
        unitText: '구',
      ),
    ],
    adImage: ReportTrainingAssets.adBanner,
    adCount: 3,
    swingTitleText: '스윙영상',
    swingList: _swingList,
    clubTitleText: '클럽 측정',
    clubList: _clubList,
    allViewText: '전체보기',
  );

  /// 빈 상태 (37869:29814) — 누적 기록 '-' 흐리게 · 가상 데이터 안내 · 전체보기 없음
  static const empty = ReportTrainingViewData(
    viewState: ViewState.empty,
    tabList: _tabList,
    recentClubTitleText: '최근 연습한 클럽',
    clubNameText: '드라이버',
    clubValueText: '0.0m',
    clubGradeIcon: ReportTrainingAssets.gradeS,
    clubImage: ReportTrainingAssets.clubDriver,
    clubReflectionImage: ReportTrainingAssets.clubDriverReflection,
    statList: [
      ReportTrainingStatData(
        titleText: '누적 연습 시간',
        valueText: '-',
        unitText: '분',
      ),
      ReportTrainingStatData(
        titleText: '누적 연습 볼 수',
        valueText: '-',
        unitText: '구',
      ),
    ],
    adImage: ReportTrainingAssets.adBanner,
    adCount: 3,
    swingTitleText: '스윙영상',
    swingSubText: _virtualText,
    swingList: _swingList,
    clubTitleText: '클럽 측정',
    clubSubText: _virtualText,
    clubList: _clubList,
  );
}
