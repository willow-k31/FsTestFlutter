import 'package:flutter/material.dart';

import '../../components/navigation/app_bottom_navigation.dart';
import '../../components/tab/app_tab.dart';
import '../../theme/app_tokens.dart';
import '../../view_state.dart';
import 'contents/report_training_list_item.dart';
import 'report_home_ad.dart';
import 'report_training_club.dart';
import 'report_training_recent.dart';
import 'report_training_swing.dart';

/// 누적 연습 기록 한 칸 (누적 연습 시간 · 누적 연습 볼 수)
class ReportTrainingStatData {
  const ReportTrainingStatData({
    required this.titleText,
    required this.valueText,
    required this.unitText,
  });

  /// '누적 연습 시간'
  final String titleText;

  /// '10,290' — 빈 상태 '-'
  final String valueText;

  /// '분' · '구'
  final String unitText;
}

/// 스윙영상 썸네일 한 개 (Figma thumbnailReport)
class ReportTrainingSwingData {
  const ReportTrainingSwingData({
    required this.titleText,
    required this.valueText,
    this.image,
  });

  /// '어프로치'
  final String titleText;

  /// '20.1m'
  final String valueText;

  /// 영상 썸네일 이미지 경로 — null 이면 빈 썸네일 기호
  final String? image;
}

/// 리포트 트레이닝 화면 값 — Figma 02.0.CategoryHome_Report_Training
class ReportTrainingViewData {
  const ReportTrainingViewData({
    this.viewState = ViewState.loaded,
    required this.tabList,
    this.selectedTabIndex = 1,
    required this.recentClubTitleText,
    required this.clubNameText,
    required this.clubValueText,
    this.clubGradeIcon,
    this.clubImage,
    this.clubReflectionImage,
    required this.statList,
    this.adImage,
    this.adCount = 0,
    this.adIndex = 0,
    required this.swingTitleText,
    this.swingCountText,
    this.swingSubText,
    required this.swingList,
    required this.clubTitleText,
    this.clubCountText,
    this.clubSubText,
    required this.clubList,
    this.allViewText,
  });

  /// loaded(기본) · empty(기록 부족 — 누적 기록 흐리게 · 가상 데이터 안내)
  final ViewState viewState;

  /// 위 탭 — ['스크린', '트레이닝']
  final List<String> tabList;
  final int selectedTabIndex;

  /// '최근 연습한 클럽'
  final String recentClubTitleText;

  /// '드라이버'
  final String clubNameText;

  /// '275.5m' · 빈 상태 '0.0m'
  final String clubValueText;

  /// 클럽 등급 아이콘 경로 (scorecard/flGrade) — null 이면 없음
  final String? clubGradeIcon;

  /// 클럽 이미지 경로 — null 이면 그리지 않음
  final String? clubImage;

  /// 클럽 이미지 아래 바닥 반사 이미지 경로 — null 이면 그리지 않음
  final String? clubReflectionImage;

  /// 누적 기록 2칸
  final List<ReportTrainingStatData> statList;

  /// 광고 배너 이미지 경로 — null 이면 광고 줄 없음
  final String? adImage;

  /// 광고 장 수 · 지금 장 (0 부터)
  final int adCount;
  final int adIndex;

  /// '스윙영상'
  final String swingTitleText;

  /// 제목 옆 횟수 '3회' — 시안(11-18)에서 빠짐, null 이면 없음
  final String? swingCountText;

  /// 빈 상태 안내 '아래 데이터는 가상 스코어입니다.' — 없으면 null
  final String? swingSubText;

  /// 스윙영상 썸네일 (가로 스크롤)
  final List<ReportTrainingSwingData> swingList;

  /// '클럽 측정'
  final String clubTitleText;

  /// 제목 옆 횟수 — 시안(11-18)에서 빠짐, null 이면 없음
  final String? clubCountText;

  /// 빈 상태 안내 — 없으면 null
  final String? clubSubText;

  /// 클럽 측정 줄 (report/trainingList)
  final List<ReportTrainingListItemData> clubList;

  /// '전체보기' — null 이면 버튼 없음 (빈 상태 시안)
  final String? allViewText;

  bool get isEmpty => viewState == ViewState.empty;
}

/// 리포트 트레이닝 — 위 탭 · 최근 연습한 클럽 · 광고 · 스윙영상 · 클럽 측정 · 아래 내비
class ReportTrainingView extends StatelessWidget {
  const ReportTrainingView({
    super.key,
    required this.data,
    this.onTabTap,
    this.onAdTap,
    this.onSwingTap,
    this.onClubTap,
    this.onAllViewTap,
    this.onNavigationTap,
    this.onQrTap,
  });

  final ReportTrainingViewData data;

  /// 위 탭 (스크린 · 트레이닝)
  final ValueChanged<int>? onTabTap;

  /// 광고 배너
  final VoidCallback? onAdTap;

  /// 스윙영상 썸네일 (순서)
  final ValueChanged<int>? onSwingTap;

  /// 클럽 측정 줄 (순서)
  final ValueChanged<int>? onClubTap;

  /// 클럽 측정 전체보기
  final VoidCallback? onAllViewTap;

  /// 아래 내비 탭
  final ValueChanged<AppBottomNavigationTab>? onNavigationTap;

  /// 아래 내비 QR
  final VoidCallback? onQrTap;

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.paddingOf(context);
    return Material(
      color: AppColors.backgroundPrimary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 상태 바 자리 (기기 상단 inset)
          ColoredBox(
            color: AppColors.surfacePrimary,
            child: SizedBox(height: inset.top),
          ),
          ColoredBox(
            color: AppColors.surfacePrimary,
            child: AppTabCombination(
              tabs: data.tabList,
              selectedIndex: data.selectedTabIndex,
              onChange: onTabTap,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ReportTrainingRecent(data: data),
                  if (data.adImage != null) ...[
                    const SizedBox(height: AppSpacing.gapContainerSm),
                    ReportHomeAd(
                      image: data.adImage!,
                      count: data.adCount,
                      index: data.adIndex,
                      onTap: onAdTap,
                    ),
                  ],
                  ReportTrainingSwing(data: data, onSwingTap: onSwingTap),
                  ReportTrainingClub(
                    data: data,
                    onClubTap: onClubTap,
                    onAllViewTap: onAllViewTap,
                  ),
                ],
              ),
            ),
          ),
          AppBottomNavigation(
            selected: AppBottomNavigationTab.report,
            onChange: onNavigationTap,
            onQrTap: onQrTap,
          ),
          ColoredBox(
            color: AppColors.surfacePrimary,
            child: SizedBox(height: inset.bottom),
          ),
        ],
      ),
    );
  }
}
