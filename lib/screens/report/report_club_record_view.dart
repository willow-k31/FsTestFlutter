import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import '../../view_state.dart';
import 'contents/report_club_record_item.dart';
import 'report_club_record_empty_info.dart';
import 'report_club_record_group.dart';
import 'report_club_record_header.dart';
import 'report_home_view.dart' show reportHomeEmptyOpacity;

/// 달 묶음 하나 (Figma '2023년 12월' — labelDate + 줄)
class ReportClubRecordGroupData {
  const ReportClubRecordGroupData({
    required this.dateText,
    required this.countText,
    required this.unitText,
    required this.itemList,
  });

  /// '2023년 12월'
  final String dateText;

  /// '3' · '회'
  final String countText;
  final String unitText;

  /// 클럽 측정 줄
  final List<ReportClubRecordItemData> itemList;
}

/// 클럽 측정 기록 화면 값 — Figma 02.0.CategoryHome_Report_Club_record
class ReportClubRecordViewData {
  const ReportClubRecordViewData({
    this.viewState = ViewState.loaded,
    required this.titleText,
    required this.tabList,
    this.selectedTabIndex = 0,
    this.emptyTitleText,
    this.emptySubText,
    required this.groupList,
  });

  /// loaded(기본) · empty(기록 없음 — 안내 + 가상 데이터 흐리게)
  final ViewState viewState;

  /// 앱 바 '클럽 측정'
  final String titleText;

  /// 위 탭 — ['기록', '클럽별 통계']
  final List<String> tabList;
  final int selectedTabIndex;

  /// 빈 상태 안내 제목 '클럽 측정을 하면\n자세한 샷 정보를 확인할 수 있어요.'
  final String? emptyTitleText;

  /// 빈 상태 안내 '아래 데이터는 가상 스코어입니다.'
  final String? emptySubText;

  /// 달 묶음 (최근 달부터)
  final List<ReportClubRecordGroupData> groupList;

  bool get isEmpty => viewState == ViewState.empty;
}

/// 클럽 측정 기록 — 머리(앱 바 · 탭) · (빈 상태 안내) · 달 묶음 목록
class ReportClubRecordView extends StatelessWidget {
  const ReportClubRecordView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onTabTap,
    this.onRecordTap,
  });

  final ReportClubRecordViewData data;

  /// 앱 바 뒤로
  final VoidCallback? onBackTap;

  /// 위 탭 (기록 · 클럽별 통계)
  final ValueChanged<int>? onTabTap;

  /// 클럽 측정 줄 — (달 묶음 순서, 줄 순서)
  final void Function(int groupIndex, int itemIndex)? onRecordTap;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    return Material(
      color: AppColors.backgroundPrimary,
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
              // 위 20 · 좌우 18 · 아래 padding/screen-bottom 40 (+ inset)
              padding: EdgeInsets.fromLTRB(
                AppSpacing.paddingGlobal,
                AppSpacing.paddingContainerSm,
                AppSpacing.paddingGlobal,
                AppSpacing.paddingScreenBottom + bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (data.isEmpty && data.emptyTitleText != null) ...[
                    ReportClubRecordEmptyInfo(
                      titleText: data.emptyTitleText!,
                      subText: data.emptySubText,
                    ),
                    const SizedBox(height: AppSpacing.gapContainerSm),
                  ],
                  for (var g = 0; g < data.groupList.length; g++) ...[
                    if (g > 0)
                      const SizedBox(height: AppSpacing.gapContainerSm),
                    // 빈 상태 — 가상 데이터 묶음 흐리게 (시안 opacity 50%)
                    Opacity(
                      opacity: data.isEmpty ? reportHomeEmptyOpacity : 1,
                      child: ReportClubRecordGroup(
                        data: data.groupList[g],
                        onItemTap: onRecordTap == null
                            ? null
                            : (i) => onRecordTap!(g, i),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
