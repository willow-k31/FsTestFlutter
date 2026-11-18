import 'package:flutter/material.dart';

import '../../components/scorecard/app_scorecard.dart';
import 'contents/report_scorecard_detail_player_card.dart';
import 'report_scorecard_detail_view.dart';

/// 스코어카드 (Main Frame) — 플레이어(팀) 카드 사이 24 → 범례(scorecardFooter)
class ReportScorecardDetailScorecard extends StatelessWidget {
  const ReportScorecardDetailScorecard({
    super.key,
    required this.data,
    this.onExpandedChange,
    this.onTeamMemberTap,
  });

  final ReportScorecardDetailViewData data;
  final void Function(int index, bool isExpanded)? onExpandedChange;
  final void Function(int index, bool isOpen)? onTeamMemberTap;

  // 토큰 대기: 카드 사이 · 범례 위 24 (Main Frame gap)
  static const _cardGap = 24.0;

  @override
  Widget build(BuildContext context) {
    final isMatch = data.gameType == ReportScorecardDetailGameType.match;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < data.playerList.length; i++) ...[
          if (i > 0) const SizedBox(height: _cardGap),
          ReportScorecardDetailPlayerCard(
            data: data.playerList[i],
            gameType: data.gameType,
            onExpandedChange: onExpandedChange == null
                ? null
                : (v) => onExpandedChange!(i, v),
            onTeamMemberTap: onTeamMemberTap == null
                ? null
                : (v) => onTeamMemberTap!(i, v),
          ),
        ],
        const SizedBox(height: _cardGap),
        AppScorecardFooter(
          footerInfo: isMatch
              ? AppScorecardFooterInfo.foursome
              : AppScorecardFooterInfo.stack,
        ),
      ],
    );
  }
}
