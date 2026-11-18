import 'package:flutter/material.dart';

import '../../components/divider/app_divider.dart';
import '../../theme/app_tokens.dart';
import '../../view_state.dart';
import 'contents/report_shot_data_stat_row.dart';
import 'report_club_record_header.dart';
import 'report_shot_data_profile.dart';

/// 비교 한 줄 값 (Figma Stat row)
class ReportShotDataCompareStatData {
  const ReportShotDataCompareStatData({
    required this.myValueText,
    required this.myUnitText,
    required this.nameText,
    required this.compareText,
    this.isBetter = true,
    required this.otherValueText,
    required this.otherUnitText,
  });

  /// 내 값 '192.4' · 'm'
  final String myValueText;
  final String myUnitText;

  /// '비거리'
  final String nameText;

  /// '평균보다 +2.0'
  final String compareText;

  /// 평균보다 좋음(contents/brand) · 나쁨(functional/s1)
  final bool isBetter;

  /// 비교 상대 값 '192.4' · 'm'
  final String otherValueText;
  final String otherUnitText;
}

/// 샷 데이터 · 평균기록 비교 화면 값 — Figma 02.0.CategoryHome_Report_ShotData_compare
class ReportShotDataCompareViewData {
  const ReportShotDataCompareViewData({
    this.viewState = ViewState.loaded,
    required this.titleText,
    required this.tabList,
    this.selectedTabIndex = 1,
    this.myImage,
    required this.myNameText,
    required this.vsText,
    this.compareImage,
    required this.compareNameText,
    required this.statList,
  });

  /// loaded 만 시안 있음 (빈 상태 · 로딩 · 에러 시안 없음)
  final ViewState viewState;

  /// 앱 바 '드라이버 샷 데이터'
  final String titleText;

  /// 위 탭 — ['내기록', '평균기록 비교']
  final List<String> tabList;
  final int selectedTabIndex;

  /// 내 사진 경로 (null 이면 기본 프로필) · 이름 '수내이덕화'
  final String? myImage;
  final String myNameText;

  /// 'VS'
  final String vsText;

  /// 비교 상대 사진 경로 (null 이면 기본 프로필) · 등급 이름 '초보 플레이어'
  final String? compareImage;
  final String compareNameText;

  /// 비교 줄 (비거리 · 볼스피드 · 발사각 · 백스핀)
  final List<ReportShotDataCompareStatData> statList;
}

/// 샷 데이터 · 평균기록 비교 — 머리(앱 바 · 탭) · 나 VS 상대 · 비교 카드
class ReportShotDataCompareView extends StatelessWidget {
  const ReportShotDataCompareView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onTabTap,
    this.onCompareTap,
  });

  final ReportShotDataCompareViewData data;

  /// 앱 바 뒤로
  final VoidCallback? onBackTap;

  /// 위 탭 (내기록 · 평균기록 비교)
  final ValueChanged<int>? onTabTap;

  /// 비교 상대 이름 ▾ — 등급 고르기
  final VoidCallback? onCompareTap;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    return Material(
      color: AppColors.backgroundSecondary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ReportClubRecordHeader(
            titleText: data.titleText,
            tabList: data.tabList,
            selectedTabIndex: data.selectedTabIndex,
            onBackTap: onBackTap,
            onTabTap: onTabTap,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.paddingGlobal,
                AppSpacing.paddingContainerSm,
                AppSpacing.paddingGlobal,
                AppSpacing.paddingScreenBottom + bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ReportShotDataProfile(
                    myImage: data.myImage,
                    myNameText: data.myNameText,
                    vsText: data.vsText,
                    compareImage: data.compareImage,
                    compareNameText: data.compareNameText,
                    onCompareTap: onCompareTap,
                  ),
                  const SizedBox(height: AppSpacing.gapContainerMd),
                  // 비교 카드 (Figma Stats container) — surface/primary · radius/xl · 위아래 10
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.surfacePrimary,
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.paddingCard2xs,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var i = 0; i < data.statList.length; i++) ...[
                            if (i > 0)
                              const AppDivider(type: AppDividerType.thin),
                            ReportShotDataStatRow(data: data.statList[i]),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
