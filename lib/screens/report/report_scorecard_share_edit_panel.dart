import 'package:flutter/material.dart';

import '../../components/tab/app_tab.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_scorecard_share_background_item.dart';
import 'contents/report_scorecard_share_layout_item.dart';
import 'report_scorecard_share_card.dart';

/// 편집형 아래 탭 — 배경 · 레이아웃 (시안 11-18 에서 text 탭이 빠짐)
enum ReportScorecardShareEditTab { background, layout }

/// 편집형 아래 — tabCombination(scrollable) → 30 → 고르기 줄 → 아래 40 (Figma bottom cont)
class ReportScorecardShareEditPanel extends StatelessWidget {
  const ReportScorecardShareEditPanel({
    super.key,
    required this.tabList,
    required this.editTab,
    required this.backgroundList,
    required this.selectedBackgroundIndex,
    required this.layoutList,
    required this.selectedLayout,
    this.onEditTabTap,
    this.onBackgroundTap,
    this.onLayoutTap,
  });

  /// '배경' · '레이아웃'
  final List<String> tabList;
  final ReportScorecardShareEditTab editTab;
  final List<ReportScorecardShareBackgroundData> backgroundList;
  final int selectedBackgroundIndex;
  final List<ReportScorecardShareLayoutOptionData> layoutList;
  final ReportScorecardShareLayout selectedLayout;
  final ValueChanged<int>? onEditTabTap;
  final ValueChanged<int>? onBackgroundTap;
  final ValueChanged<int>? onLayoutTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.paddingScreenBottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.gapContainerMd,
        children: [
          AppTabCombination(
            type: AppTabCombinationType.scrollable,
            tabs: tabList,
            selectedIndex: editTab.index,
            onChange: onEditTabTap,
          ),
          switch (editTab) {
            ReportScorecardShareEditTab.background => _BackgroundRow(
              backgroundList: backgroundList,
              selectedIndex: selectedBackgroundIndex,
              onTap: onBackgroundTap,
            ),
            ReportScorecardShareEditTab.layout => _LayoutRow(
              layoutList: layoutList,
              selectedLayout: selectedLayout,
              onTap: onLayoutTap,
            ),
          },
        ],
      ),
    );
  }
}

/// 배경 고르기 — 좌우 padding/global 18 · 양끝 정렬 (Figma Icon group)
class _BackgroundRow extends StatelessWidget {
  const _BackgroundRow({
    required this.backgroundList,
    required this.selectedIndex,
    this.onTap,
  });

  final List<ReportScorecardShareBackgroundData> backgroundList;
  final int selectedIndex;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.paddingGlobal),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (var i = 0; i < backgroundList.length; i++)
            ReportScorecardShareBackgroundItem(
              data: backgroundList[i],
              isSelected: i == selectedIndex,
              onTap: onTap == null ? null : () => onTap!(i),
            ),
        ],
      ),
    );
  }
}

/// 레이아웃 고르기 — 가로 스크롤 · 좌우 padding/global 18 · 사이 gap/contents/card 10 (Figma img_layout)
class _LayoutRow extends StatelessWidget {
  const _LayoutRow({
    required this.layoutList,
    required this.selectedLayout,
    this.onTap,
  });

  final List<ReportScorecardShareLayoutOptionData> layoutList;
  final ReportScorecardShareLayout selectedLayout;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.paddingGlobal),
      child: Row(
        spacing: AppSpacing.gapContentsCard,
        children: [
          for (var i = 0; i < layoutList.length; i++)
            ReportScorecardShareLayoutItem(
              data: layoutList[i],
              isSelected: layoutList[i].layout == selectedLayout,
              onTap: onTap == null ? null : () => onTap!(i),
            ),
        ],
      ),
    );
  }
}
