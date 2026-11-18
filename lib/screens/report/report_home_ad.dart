import 'package:flutter/material.dart';

import '../../components/indicator/app_indicator.dart';
import '../../theme/app_tokens.dart';

/// 광고 배너 (Figma ad) — 좌우 18 · radius/md · 오른쪽 위 18 안쪽에 carouselDot (ActiveWhite · DefaultDim, 사이 6)
class ReportHomeAd extends StatelessWidget {
  const ReportHomeAd({
    super.key,
    required this.image,
    required this.count,
    required this.index,
    this.onTap,
  });

  /// 배너 이미지 경로
  final String image;

  /// 장 수 · 지금 장 (0 부터)
  final int count;
  final int index;
  final VoidCallback? onTap;

  // 토큰 대기: 광고 배너 높이 90
  static const _height = 90.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.paddingGlobal),
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          height: _height,
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: Image.asset(image, fit: BoxFit.cover),
                ),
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
