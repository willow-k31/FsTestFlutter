import 'package:flutter/material.dart';

import '../../components/app_bar/app_app_bar.dart';
import '../../components/tab/app_tab.dart';
import '../../theme/app_tokens.dart';

/// 머리 (Figma header) — AppAppBar(가운데 제목 · 뒤로) + AppTabCombination normal 48
class ReportClubStatsHeader extends StatelessWidget {
  const ReportClubStatsHeader({
    super.key,
    required this.titleText,
    required this.tabList,
    required this.selectedTabIndex,
    this.onBackTap,
    this.onTabTap,
  });

  final String titleText;
  final List<String> tabList;
  final int selectedTabIndex;
  final VoidCallback? onBackTap;
  final ValueChanged<int>? onTabTap;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surfacePrimary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppAppBar(
            state: AppAppBarState.center,
            titleText: titleText,
            hasIconRight1st: false,
            hasIconRight2nd: false,
            onIconLeft: onBackTap,
          ),
          AppTabCombination(
            type: AppTabCombinationType.normal,
            tabs: tabList,
            selectedIndex: selectedTabIndex,
            onChange: onTabTap,
          ),
        ],
      ),
    );
  }
}
