import 'package:flutter/material.dart';

import '../../components/button/app_button.dart';
import '../../components/container/app_container.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_screen_list_item.dart';
import 'report_home_view.dart';

/// 스코어카드 (Figma containerContentsDefault) — 줄(report/screenList) 이어 붙임 + 전체보기 버튼 Sm · Line
class ReportHomeScorecard extends StatelessWidget {
  const ReportHomeScorecard({
    super.key,
    required this.data,
    this.onScorecardTap,
    this.onAllViewTap,
  });

  final ReportHomeViewData data;
  final ValueChanged<int>? onScorecardTap;
  final VoidCallback? onAllViewTap;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      titleText: data.scorecardTitleText,
      totalCount: data.scorecardCountText,
      hasSubText: data.scorecardSubText != null,
      subText: data.scorecardSubText,
      hasIcon: false,
      contents: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 시안(11-18): contents 슬롯 gap 10 (gap/contents/card) — 줄 사이 · 버튼 위
          for (var i = 0; i < data.scorecardList.length; i++) ...[
            ReportScreenListItem(
              data: data.scorecardList[i],
              onTap: onScorecardTap == null ? null : () => onScorecardTap!(i),
            ),
            const SizedBox(height: AppSpacing.gapContentsCard),
          ],
          AppButton(
            size: AppButtonSize.sm,
            type: AppButtonType.line,
            color: AppButtonColor.grey,
            btnText: data.allViewText,
            onTap: onAllViewTap,
          ),
        ],
      ),
    );
  }
}
