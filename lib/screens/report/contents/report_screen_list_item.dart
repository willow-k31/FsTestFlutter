import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../components/chips/app_chips.dart';
import '../../../components/card/app_card.dart';
import '../../../theme/app_tokens.dart';
import '../report_assets.dart';

/// 스코어카드 한 줄 (Figma report/screenList) — 리포트 홈 · 스코어카드 목록 공용
class ReportScreenListItemData {
  const ReportScreenListItemData({
    required this.dateText,
    required this.playerCountText,
    required this.holeText,
    required this.courseText,
    required this.scoreText,
    this.badgeText,
    this.gameMode,
    this.isScoreDimmed = false,
    this.hasHoleInOne = false,
    this.hasEagle = false,
    this.hasCondor = false,
    this.hasAlbatross = false,
  });

  /// '12월 18일'
  final String dateText;

  /// 날짜 옆 배지 — 'Q' (없으면 null)
  final String? badgeText;

  /// 경기 방식 아이콘 (16) — null 이면 안 그림
  final ReportGameMode? gameMode;

  /// 점수를 흐리게 (contents/tertiary) — 시안(11-18) 줄 하나가 회색. 의미 확인 필요(미완료 라운드?)
  final bool isScoreDimmed;

  /// '3명'
  final String playerCountText;

  /// '18H'
  final String holeText;

  /// 골프장 — 두 줄까지, 넘치면 말줄임
  final String courseText;

  /// '98'
  final String scoreText;

  final bool hasHoleInOne;
  final bool hasEagle;
  final bool hasCondor;
  final bool hasAlbatross;
}

/// report/screenList — surface/secondary · radius/md · 위 16 아래 12 좌우 18 · 줄 사이 10
class ReportScreenListItem extends StatelessWidget {
  const ReportScreenListItem({super.key, required this.data, this.onTap});

  final ReportScreenListItemData data;
  final VoidCallback? onTap;

  // 토큰 대기: 최소 높이 88 (report/screenList min-h)
  static const _minHeight = 88.0;

  // 토큰 대기: 구분선 길이 9 (meta separatorLine)
  static const _separatorHeight = 9.0;

  @override
  Widget build(BuildContext context) {
    final metaStyle = AppTypography.mediumH7.copyWith(
      color: AppColors.contentsSecondary,
    );
    return Container(
      constraints: const BoxConstraints(minHeight: _minHeight),
      decoration: BoxDecoration(
        color: AppColors.surfaceSecondary,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      // ── 인터랙션 시작: 카드 리플 (motion-ripple · 허브 AppCardInk) ──
      child: AppCardInk(
        onTap: onTap,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.paddingGlobal,
          AppSpacing.paddingCardMd,
          AppSpacing.paddingGlobal,
          AppSpacing.paddingCardXs,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Text(data.dateText, style: metaStyle),
                      if (data.badgeText != null) ...[
                        const SizedBox(width: AppSpacing.gapContentsSm),
                        AppBadge(
                          color: AppBadgeColor.grey700,
                          text: data.badgeText!,
                        ),
                      ],
                    ],
                  ),
                ),
                if (data.gameMode != null) ...[
                  SvgPicture.asset(
                    data.gameMode!.iconSm,
                    width: AppSize.icon3xs,
                    height: AppSize.icon3xs,
                  ),
                  const SizedBox(width: AppSpacing.gapContentsLg),
                ],
                Text(data.playerCountText, style: metaStyle),
                const SizedBox(width: AppSpacing.gapContentsLg),
                Container(
                  width: AppStroke.thin,
                  height: _separatorHeight,
                  color: AppColors.borderTertiary,
                ),
                const SizedBox(width: AppSpacing.gapContentsLg),
                Text(data.holeText, style: metaStyle),
              ],
            ),
            const SizedBox(height: AppSpacing.gapContentsXl),
            Row(
              children: [
                Expanded(
                  child: Text(
                    data.courseText,
                    // 시안: 두 줄까지, 넘치면 말줄임 (두 줄이면 줄 높이 104)
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.boldH4.copyWith(
                      color: AppColors.contentsPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.gapContentsXl),
                _GameBadgeSet(data: data),
                const SizedBox(width: AppSpacing.gapContentsLg),
                Text(
                  data.scoreText,
                  style: AppTypography.boldS1.copyWith(
                    color: data.isScoreDimmed
                        ? AppColors.contentsTertiary
                        : AppColors.contentsPrimary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      // ── 인터랙션 끝: 카드 리플 ──
    );
  }
}

/// gameBadgeSet — 홀인원 · 이글 · 콘도르 · 알바트로스 (12, gap 4)
class _GameBadgeSet extends StatelessWidget {
  const _GameBadgeSet({required this.data});

  final ReportScreenListItemData data;

  @override
  Widget build(BuildContext context) {
    final assets = [
      if (data.hasHoleInOne) ReportAssets.gameHoleinone,
      if (data.hasEagle) ReportAssets.gameEagle,
      if (data.hasCondor) ReportAssets.gameCondor,
      if (data.hasAlbatross) ReportAssets.gameAlbatross,
    ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < assets.length; i++) ...[
          if (i > 0) const SizedBox(width: AppSpacing.gapContentsSm),
          SvgPicture.asset(assets[i], height: AppSize.icon4xs),
        ],
      ],
    );
  }
}
