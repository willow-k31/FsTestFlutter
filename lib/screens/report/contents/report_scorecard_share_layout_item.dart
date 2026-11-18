import 'package:flutter/material.dart';

import '../../../theme/app_tokens.dart';
import '../report_scorecard_share_card.dart';
import '../report_scorecard_share_style.dart';

/// 레이아웃 고르기 한 칸 데이터 — 레이아웃과 썸네일 이미지 (Figma img_layout › A~F)
class ReportScorecardShareLayoutOptionData {
  const ReportScorecardShareLayoutOptionData({
    required this.layout,
    required this.thumbnail,
  });

  final ReportScorecardShareLayout layout;

  /// 레이아웃 썸네일 (시스템 이미지)
  final ImageProvider thumbnail;
}

/// 레이아웃 고르기 한 칸 90×90 — radius/sm 4 · 테두리 0.5 border/primary.
/// 고른 칸은 흰 막 60%(토큰 대기) + 테두리 2 border/brand
class ReportScorecardShareLayoutItem extends StatelessWidget {
  const ReportScorecardShareLayoutItem({
    super.key,
    required this.data,
    this.isSelected = false,
    this.onTap,
  });

  final ReportScorecardShareLayoutOptionData data;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.sm);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox.square(
        dimension: ReportScorecardShareStyle.layoutThumbSize,
        child: ClipRRect(
          borderRadius: radius,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image(image: data.thumbnail, fit: BoxFit.cover),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: isSelected
                      ? ReportScorecardShareStyle.selectedOverlay
                      : null,
                  borderRadius: radius,
                  border: Border.all(
                    color: isSelected
                        ? AppColors.borderBrand
                        : AppColors.borderPrimary,
                    width: isSelected ? AppStroke.thick : AppStroke.thin,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
