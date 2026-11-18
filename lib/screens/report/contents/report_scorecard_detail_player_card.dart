import 'package:flutter/material.dart';

import '../../../components/scorecard/app_scorecard.dart';
import '../report_scorecard_detail_view.dart';
import 'report_scorecard_detail_avatar.dart';

/// 플레이어(팀) 한 장 — 허브 AppScorecard (프로필 + 점수 영역 접기).
/// 점수 영역은 시안 Score 순서 그대로: (dividerDefault → 줄) 반복.
/// 시안(11-18): 묶음 맨 위(점수 영역 위 · 전반 · 후반 경계)는 border/secondary, 묶음 안 줄 사이는 border/primary.
/// AppScorecardHalf 는 줄을 모두 구분선으로 감싸 SCORE 와 PUTT 사이가 같아 허브 줄을 직접 이어 붙임
class ReportScorecardDetailPlayerCard extends StatelessWidget {
  const ReportScorecardDetailPlayerCard({
    super.key,
    required this.data,
    required this.gameType,
    this.onExpandedChange,
    this.onTeamMemberTap,
  });

  final ReportScorecardDetailPlayerData data;
  final ReportScorecardDetailGameType gameType;
  final ValueChanged<bool>? onExpandedChange;
  final ValueChanged<bool>? onTeamMemberTap;

  @override
  Widget build(BuildContext context) {
    return AppScorecard(
      name: data.nameText,
      scoreB: data.scoreText,
      scoreReg: data.scoreDiffText ?? '',
      showScoreReg: data.scoreDiffText != null,
      meIco: data.isMe,
      team: data.memberCountText != null,
      teamText: data.memberCountText,
      members: data.memberList,
      avatar: ReportScorecardDetailAvatar(data: data.avatar),
      defaultExpanded: data.isExpanded,
      onExpandedChange: onExpandedChange,
      onTeamClick: onTeamMemberTap,
      children: [for (final half in data.halfList) ..._rows(half)],
    );
  }

  List<Widget> _rows(ReportScorecardDetailHalfData half) {
    final isMatch = gameType == ReportScorecardDetailGameType.match;
    return [
      const AppScorecardDivider(strong: true),
      AppScorecardHoleLabel(holeInfo: half.holeSide),
      const AppScorecardDivider(),
      AppScorecardHoleInfo(values: half.parList, total: half.parTotalText),
      const AppScorecardDivider(),
      if (isMatch)
        AppScorecardMatchScore(
          results: half.matchList,
          total:
              half.matchTotal ?? (state: AppMatchState.scoreAS, scoreNum: ''),
        )
      else ...[
        AppScorecardStrokeScore(
          scores: half.scoreList,
          total: half.scoreTotalText,
        ),
        const AppScorecardDivider(),
        AppScorecardPutt(values: half.puttList, total: half.puttTotalText),
      ],
    ];
  }
}
