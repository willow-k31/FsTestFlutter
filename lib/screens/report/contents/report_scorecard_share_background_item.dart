import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../theme/app_tokens.dart';
import '../report_scorecard_share_style.dart';

/// 배경 고르기 한 칸 데이터 (Figma Icon container)
class ReportScorecardShareBackgroundData {
  const ReportScorecardShareBackgroundData({
    required this.iconAsset,
    required this.labelText,
    required this.iconSize,
  });

  /// 아이콘 에셋 (여러 색 그대로 — 색을 덮지 않음)
  final String iconAsset;

  /// '캐릭터' · '코스' · '카메라' · '앨범'
  final String labelText;

  /// 아이콘 크기 — 시안 그대로 (코스 24×30 · 카메라 32 · 앨범 24 · 캐릭터 21.6×18.9)
  final Size iconSize;
}

/// 배경 고르기 한 칸 — 폭 60: 원 60(surface/secondary) 가운데 아이콘 → 8 → 이름 medium/c1 contents/secondary.
/// 고른 칸은 원 위에 흰 막 60%(토큰 대기) + 테두리 2 border/brand
class ReportScorecardShareBackgroundItem extends StatelessWidget {
  const ReportScorecardShareBackgroundItem({
    super.key,
    required this.data,
    this.isSelected = false,
    this.onTap,
  });

  final ReportScorecardShareBackgroundData data;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: AppSize.icon3xl,
        child: Column(
          spacing: AppSpacing.gapContentsLg,
          children: [
            SizedBox.square(
              dimension: AppSize.icon3xl,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.surfaceSecondary,
                    ),
                    child: SizedBox.expand(),
                  ),
                  SvgPicture.asset(
                    data.iconAsset,
                    width: data.iconSize.width,
                    height: data.iconSize.height,
                  ),
                  if (isSelected)
                    DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ReportScorecardShareStyle.selectedOverlay,
                        border: Border.all(
                          color: AppColors.borderBrand,
                          width: AppStroke.thick,
                          strokeAlign: BorderSide.strokeAlignCenter,
                        ),
                      ),
                      child: const SizedBox.expand(),
                    ),
                ],
              ),
            ),
            Text(
              data.labelText,
              textAlign: TextAlign.center,
              maxLines: 1,
              style: AppTypography.mediumC1.copyWith(
                color: AppColors.contentsSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
