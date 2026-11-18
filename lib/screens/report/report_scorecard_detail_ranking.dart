import 'package:flutter/material.dart';

import '../../components/container/app_container.dart';
import '../../components/divider/app_divider.dart';
import '../../components/row/app_row_list.dart';
import '../../theme/app_tokens.dart';
import 'report_scorecard_detail_view.dart';

/// 랭킹보드 (containerContentsDefault + 새로고침) — 회색 상자 안에
/// 내 순위(시안 11-18: 글자 모두 contents/brand) → 20 → dividerThin → 전체 순위(상자 안에서 세로 스크롤, 줄 사이 20)
class ReportScorecardDetailRanking extends StatelessWidget {
  const ReportScorecardDetailRanking({
    super.key,
    required this.data,
    this.onRefreshTap,
  });

  final ReportScorecardDetailViewData data;
  final VoidCallback? onRefreshTap;

  // 토큰 대기: 순위 상자 고정 높이 360 (list max-h 360)
  static const _boxHeight = 360.0;

  @override
  Widget build(BuildContext context) {
    final me = data.myRanking;
    return AppContainer(
      titleText: data.rankingTitleText ?? '',
      totalCount: data.rankingCountText,
      hasSubText: false,
      onRefresh: onRefreshTap,
      contents: Container(
        height: _boxHeight,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.paddingGlobal,
          AppSpacing.paddingContainerSm,
          AppSpacing.paddingGlobal,
          0,
        ),
        decoration: BoxDecoration(
          color: AppColors.surfaceSecondary,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: AppColors.borderSecondary,
            width: AppStroke.thin,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (me != null) ...[
              _MyRankingRow(data: me),
              const SizedBox(height: AppSpacing.gapContainerSm),
              const AppDivider(type: AppDividerType.thin),
            ],
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.paddingContents2xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < data.rankingList.length; i++) ...[
                      if (i > 0)
                        const SizedBox(height: AppSpacing.gapContainerSm),
                      _row(data.rankingList[i]),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(ReportScorecardDetailRankingData r) => AppRankingListSingle(
    ranking: r.rankText,
    nickname: r.nameText,
    hasLuckIcon: false,
    hasResult: false,
    valueStroke: r.scoreText,
  );
}

/// 내 순위 줄 — 허브 AppRankingListSingle 과 같은 배치(순위 28 · 4 · 이름 최대 150 | 8 | 기록)에
/// 글자색만 contents/brand. 허브 줄에 색 옵션이 없어 화면에서 그림 (허브 반영 요청 대상)
class _MyRankingRow extends StatelessWidget {
  const _MyRankingRow({required this.data});

  final ReportScorecardDetailRankingData data;

  // 토큰 대기: 순위 칸 28 · 이름 최대 150 (rankingListSingle)
  static const _rankWidth = 28.0;
  static const _nameMaxWidth = 150.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.paddingContents3xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                SizedBox(
                  width: _rankWidth,
                  child: Text(
                    data.rankText,
                    textAlign: TextAlign.center,
                    style: AppTypography.regularH5.copyWith(
                      color: AppColors.contentsBrand,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.gapContentsSm),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: _nameMaxWidth),
                  child: Text(
                    data.nameText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.boldH4.copyWith(
                      color: AppColors.contentsBrand,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.gapContentsLg),
          Text(
            data.scoreText,
            style: AppTypography.regularH8.copyWith(
              color: AppColors.contentsBrand,
            ),
          ),
        ],
      ),
    );
  }
}
