import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../components/container/app_container.dart';
import '../../theme/app_tokens.dart';
import 'report_scorecard_detail_assets.dart';
import 'report_scorecard_detail_view.dart';

/// 홀 공략 기록 (containerContentsToggle OUT | IN) — 홀 지도 → 홀 넘김 줄
class ReportScorecardDetailHole extends StatelessWidget {
  const ReportScorecardDetailHole({
    super.key,
    required this.data,
    this.onSideChange,
    this.onPrevTap,
    this.onNextTap,
  });

  final ReportScorecardDetailViewData data;
  final ValueChanged<AppContainerToggleState>? onSideChange;
  final VoidCallback? onPrevTap;
  final VoidCallback? onNextTap;

  // 토큰 대기: 홀 지도 높이 248 (Frame 1799)
  static const _mapHeight = 248.0;

  @override
  Widget build(BuildContext context) {
    final image = data.holeMapImage;
    return AppContainer(
      variant: AppContainerVariant.toggle,
      titleText: data.holeTitleText,
      totalCount: data.holeCountText,
      hasSubText: false,
      toggleState: data.holeSide,
      textL: data.holeOutText,
      textR: data.holeInText,
      onToggleChange: onSideChange,
      contents: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 홀 지도 — 시안은 이미지가 숨겨진 자리 표시 상자(action/primary-disabled 바탕 · action/primary 선)
          Container(
            height: _mapHeight,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.actionPrimaryDisabled,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: AppColors.actionPrimary,
                width: AppStroke.default_,
              ),
            ),
            child: image == null
                ? null
                : Image.asset(image, fit: BoxFit.contain),
          ),
          // 시안(11-18): 지도 → 홀 넘김 줄 20
          const SizedBox(height: AppSpacing.gapContainerSm),
          _HoleNav(data: data, onPrevTap: onPrevTap, onNextTap: onNextTap),
        ],
      ),
    );
  }
}

/// 홀 넘김 줄 — surface/secondary · radius/md · 안쪽 12, 네 덩어리 양끝 정렬
/// ‹ · '1H' 'Par 4' '310.0m'(사이 8) · '3온 2퍼팅'(contents/brand) · ›
class _HoleNav extends StatelessWidget {
  const _HoleNav({required this.data, this.onPrevTap, this.onNextTap});

  final ReportScorecardDetailViewData data;
  final VoidCallback? onPrevTap;
  final VoidCallback? onNextTap;

  @override
  Widget build(BuildContext context) {
    final bold = AppTypography.boldH4.copyWith(
      color: AppColors.contentsPrimary,
    );
    return Container(
      padding: const EdgeInsets.all(AppSpacing.paddingContentsMd),
      decoration: BoxDecoration(
        color: AppColors.surfaceSecondary,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _Arrow(isBack: true, onTap: onPrevTap),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(data.holeNumberText, style: bold),
              const SizedBox(width: AppSpacing.gapContentsLg),
              Text(
                data.holeParText,
                style: AppTypography.regularH5.copyWith(
                  color: AppColors.contentsPrimary,
                ),
              ),
              const SizedBox(width: AppSpacing.gapContentsLg),
              Text(data.holeDistanceText, style: bold),
            ],
          ),
          Text(
            data.holeResultText,
            style: AppTypography.boldH4.copyWith(
              color: AppColors.contentsBrand,
            ),
          ),
          _Arrow(isBack: false, onTap: onNextTap),
        ],
      ),
    );
  }
}

/// arrow/title 16 — Back 은 Forward 를 좌우로 뒤집어 그림
class _Arrow extends StatelessWidget {
  const _Arrow({required this.isBack, this.onTap});

  final bool isBack;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Transform.rotate(
        angle: isBack ? math.pi : 0,
        child: SvgPicture.asset(
          ReportScorecardDetailAssets.arrowTitleForward,
          width: AppSize.icon3xs,
          height: AppSize.icon3xs,
        ),
      ),
    );
  }
}
