import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

/// 빈 상태 안내 (Figma infoText) — 제목 bold/h2 → 10 → 설명 medium/h7 tertiary
/// 위 20 · 좌우 18 (아래 20 은 칩 줄 위 여백)
class ReportClubStatsEmptyInfo extends StatelessWidget {
  const ReportClubStatsEmptyInfo({
    super.key,
    required this.titleText,
    this.text,
  });

  /// '클럽 측정을 하면\n자세한 샷 정보를 확인할 수 있어요.'
  final String titleText;

  /// '아래 데이터는 가상 스코어입니다.' — null 이면 없음
  final String? text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.paddingGlobal,
        right: AppSpacing.paddingGlobal,
        top: AppSpacing.gapContainerSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            titleText,
            style: AppTypography.boldH2.copyWith(
              color: AppColors.contentsPrimary,
            ),
          ),
          if (text != null) ...[
            const SizedBox(height: AppSpacing.gapContentsXl),
            Text(
              text!,
              style: AppTypography.mediumH7.copyWith(
                color: AppColors.contentsTertiary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
