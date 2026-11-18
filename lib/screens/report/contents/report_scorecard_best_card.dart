import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../components/card/app_card.dart';
import '../../../theme/app_tokens.dart';
import '../report_assets.dart';

/// 베스트 스코어 카드 한 장 (Figma report/bestScoreCard)
class ReportScorecardBestCardData {
  const ReportScorecardBestCardData({
    required this.scoreText,
    required this.unitText,
    required this.courseText,
    required this.dateText,
    this.gameMode,
    this.hasHoleInOne = false,
    this.hasEagle = false,
    this.hasCondor = false,
    this.hasAlbatross = false,
  });

  /// '70'
  final String scoreText;

  /// '타'
  final String unitText;

  /// 골프장 — 두 줄까지, 넘치면 말줄임
  final String courseText;

  /// '2023.12.18'
  final String dateText;

  /// 오른쪽 위 경기 방식 아이콘 (24) — 시안에 있는 멀티 · 챌린지만 그림
  final ReportGameMode? gameMode;

  final bool hasHoleInOne;
  final bool hasEagle;
  final bool hasCondor;
  final bool hasAlbatross;

  bool get hasBadge => hasHoleInOne || hasEagle || hasCondor || hasAlbatross;
}

/// report/bestScoreCard — surface/primary · border/brand 1 · radius/xl ·
/// 위 20 · 좌우 20 · 아래 18 · 최소 높이 188 (세로 가운데)
class ReportScorecardBestCard extends StatelessWidget {
  const ReportScorecardBestCard({super.key, required this.data, this.onTap});

  final ReportScorecardBestCardData data;
  final VoidCallback? onTap;

  // 토큰 대기: 카드 폭 184 (report/bestScoreCard — 글자 폭 144 + 좌우 20)
  static const _width = 184.0;

  // 토큰 대기: 카드 최소 높이 188 (report/bestScoreCard min-h)
  static const _minHeight = 188.0;

  @override
  Widget build(BuildContext context) {
    final brand = AppColors.contentsBrand;
    return Stack(
      children: [
        Container(
          width: _width,
          constraints: const BoxConstraints(minHeight: _minHeight),
          decoration: BoxDecoration(
            color: AppColors.surfacePrimary,
            borderRadius: BorderRadius.circular(AppRadius.xl),
          ),
          // 테두리는 안쪽 선 (시안 stroke inside) — decoration 에 두면 Container 가
          // 테두리 두께만큼 안쪽 여백을 더해 카드가 2 커지고 글자 폭이 142 로 줄어든다
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: AppColors.borderBrand,
              width: AppStroke.default_,
            ),
          ),
          // ── 인터랙션 시작: 카드 리플 (motion-ripple · 허브 AppCardInk) ──
          child: AppCardInk(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.paddingCardXl,
              AppSpacing.paddingCardXl,
              AppSpacing.paddingCardXl,
              AppSpacing.paddingCardLg,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        data.scoreText,
                        style: AppTypography.boldS2.copyWith(color: brand),
                      ),
                      const SizedBox(width: AppSpacing.gapContentsXs),
                      Text(
                        data.unitText,
                        style: AppTypography.lightS3.copyWith(color: brand),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gapContentsSm),
                  if (data.hasBadge) ...[
                    _BadgeSet(data: data),
                    const SizedBox(height: AppSpacing.gapContentsMd),
                  ],
                  Text(
                    data.courseText,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.boldH4.copyWith(
                      color: AppColors.contentsPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gapContentsXl),
                  Text(
                    data.dateText,
                    style: AppTypography.mediumH7.copyWith(
                      color: AppColors.contentsSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // ── 인터랙션 끝: 카드 리플 ──
        ),
        if (data.gameMode?.iconLg != null)
          Positioned(
            top: AppSpacing.paddingCardLg,
            right: AppSpacing.paddingCardXl,
            child: SvgPicture.asset(
              data.gameMode!.iconLg!,
              width: AppSize.iconMd,
              height: AppSize.iconMd,
            ),
          ),
      ],
    );
  }
}

/// gameBadgeSet — 홀인원 · 이글 · 콘도르 · 알바트로스 (12, gap 4)
class _BadgeSet extends StatelessWidget {
  const _BadgeSet({required this.data});

  final ReportScorecardBestCardData data;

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
          SvgPicture.asset(
            assets[i],
            width: AppSize.icon4xs,
            height: AppSize.icon4xs,
          ),
        ],
      ],
    );
  }
}
