import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import 'report_shot_data_assets.dart';

/// 나 VS 비교 상대 (Figma Profile container) — 위아래 20 · 사이 16
/// 프로필 열 폭 105: 사진 72 → 10 → 이름 bold/h4. 가운데 'VS' light/s3 tertiary
/// 비교 상대 이름 + ▾ 를 누르면 [onCompareTap] (등급 고르기 시트)
class ReportShotDataProfile extends StatelessWidget {
  const ReportShotDataProfile({
    super.key,
    this.myImage,
    required this.myNameText,
    required this.vsText,
    this.compareImage,
    required this.compareNameText,
    this.onCompareTap,
  });

  /// 내 사진 경로 — null 이면 기본 프로필
  final String? myImage;
  final String myNameText;

  /// 'VS'
  final String vsText;

  /// 비교 상대 사진 경로 — null 이면 기본 프로필 (시안: 기본)
  final String? compareImage;

  /// '초보 플레이어'
  final String compareNameText;

  final VoidCallback? onCompareTap;

  // 토큰 대기: 프로필 열 폭 105
  static const _columnWidth = 105.0;

  @override
  Widget build(BuildContext context) {
    final nameStyle = AppTypography.boldH4.copyWith(
      color: AppColors.contentsPrimary,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.paddingContents2xl,
      ),
      child: IntrinsicHeight(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _column(
              image: myImage,
              name: Text(myNameText, maxLines: 1, style: nameStyle),
            ),
            const SizedBox(width: AppSpacing.gapContents3xl),
            Center(
              child: Text(
                vsText,
                style: AppTypography.lightS3.copyWith(
                  color: AppColors.contentsTertiary,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.gapContents3xl),
            _column(
              image: compareImage,
              name: GestureDetector(
                onTap: onCompareTap,
                behavior: HitTestBehavior.opaque,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(compareNameText, maxLines: 1, style: nameStyle),
                    const SizedBox(width: AppSpacing.gapContentsSm),
                    SvgPicture.asset(
                      ReportShotDataAssets.arrowDown,
                      width: AppSize.icon4xs,
                      height: AppSize.icon4xs,
                      colorFilter: const ColorFilter.mode(
                        AppColors.contentsPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 사진 72 → 10 → 이름. 이름이 열 폭보다 길면 가운데 기준으로 양쪽으로 넘침 (시안 sheet_level)
  Widget _column({required String? image, required Widget name}) {
    return SizedBox(
      width: _columnWidth,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipOval(
            child: SizedBox.square(
              dimension: AppSize.icon4xl,
              child: image == null
                  ? SvgPicture.asset(ReportShotDataAssets.profileDefault)
                  : Image.asset(image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: AppSpacing.gapContentsXl),
          // 이름 줄 높이 = bold/h4 줄 높이 (24)
          SizedBox(
            height:
                AppTypography.boldH4.fontSize! * AppTypography.boldH4.height!,
            child: OverflowBox(maxWidth: double.infinity, child: name),
          ),
        ],
      ),
    );
  }
}
