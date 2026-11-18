import 'package:flutter/material.dart';

import '../../components/indicator/app_indicator.dart';
import '../../theme/app_tokens.dart';

/// 광고 배너 (Figma ad 37696:9404) — 이미지 339×90 · radius/md · 오른쪽 위 점 (안쪽 18 · 간격 6)
/// 광고 글자 · 배경 · 그림은 광고 이미지 한 장으로 받음 (서버 이미지)
class ReportScorecardAdBanner extends StatelessWidget {
  const ReportScorecardAdBanner({
    super.key,
    required this.image,
    required this.count,
    this.index = 0,
    this.onTap,
  });

  /// 배너 이미지 에셋 경로
  final String image;

  /// 장 수 · 지금 장
  final int count;
  final int index;
  final VoidCallback? onTap;

  // 토큰 대기: 광고 배너 높이 90 (Figma ad)
  static const _height = 90.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.paddingGlobal),
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          height: _height,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.md),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
              if (count > 1)
                Positioned(
                  top: AppSpacing.paddingGlobal,
                  right: AppSpacing.paddingGlobal,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var i = 0; i < count; i++) ...[
                        if (i > 0)
                          const SizedBox(width: AppSpacing.paddingContents2xs),
                        AppCarouselDot(
                          state: i == index
                              ? AppCarouselDotState.activeWhite
                              : AppCarouselDotState.defaultDim,
                        ),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
