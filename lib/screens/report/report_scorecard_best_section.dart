import 'package:flutter/material.dart';

import '../../components/container/app_container.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_scorecard_best_card.dart';
import 'report_scorecard_list_view.dart';

/// 베스트 스코어 — containerContentsDefault (아이콘 없음 · 아래 구분선) + 카드 가로 스크롤
class ReportScorecardBestSection extends StatelessWidget {
  const ReportScorecardBestSection({
    super.key,
    required this.data,
    this.onBestTap,
  });

  final ReportScorecardListViewData data;
  final ValueChanged<int>? onBestTap;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      titleText: data.bestTitleText,
      totalCount: data.bestCountText,
      hasIcon: false,
      hasSubText: data.bestSubText != null,
      subText: data.bestSubText,
      // 시안: 카드 줄이 화면 오른쪽 끝까지 보임 (컨테이너 좌우 18 밖으로 넘침)
      contents: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < data.bestList.length; i++) ...[
              if (i > 0) const SizedBox(width: AppSpacing.gapContentsCard),
              ReportScorecardBestCard(
                data: data.bestList[i],
                onTap: onBestTap == null ? null : () => onBestTap!(i),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
