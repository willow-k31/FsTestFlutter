import 'package:flutter/material.dart';

import '../../components/app_bar/app_app_bar.dart';
import '../../components/tab/app_tab.dart';
import '../../theme/app_tokens.dart';

/// 머리 (Figma header) — 상태 바 자리 + AppAppBar(가운데 제목 · 뒤로) + 탭 2개(Normal 48)
/// 클럽 측정 기록 · 샷 데이터가 같이 씀
class ReportClubRecordHeader extends StatelessWidget {
  const ReportClubRecordHeader({
    super.key,
    required this.titleText,
    required this.tabList,
    required this.selectedTabIndex,
    this.onBackTap,
    this.onTabTap,
  });

  /// '클럽 측정' · '드라이버 샷 데이터'
  final String titleText;

  /// ['기록', '클럽별 통계'] · ['내기록', '평균기록 비교']
  final List<String> tabList;
  final int selectedTabIndex;

  final VoidCallback? onBackTap;
  final ValueChanged<int>? onTabTap;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.viewPaddingOf(context).top;
    return ColoredBox(
      color: AppColors.surfacePrimary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 상태 바 자리 (기기 상단 inset)
          SizedBox(height: top),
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
