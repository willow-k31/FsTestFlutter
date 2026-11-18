import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

/// 빈 상태 안내 (Figma infoText) — 제목 bold/h2 primary → 10 → 안내 medium/h7 tertiary
class ReportClubRecordEmptyInfo extends StatelessWidget {
  const ReportClubRecordEmptyInfo({
    super.key,
    required this.titleText,
    this.subText,
  });

  /// '클럽 측정을 하면\n자세한 샷 정보를 확인할 수 있어요.'
  final String titleText;

  /// '아래 데이터는 가상 스코어입니다.' — null 이면 없음
  final String? subText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          titleText,
          style: AppTypography.boldH2.copyWith(
            color: AppColors.contentsPrimary,
          ),
        ),
        if (subText != null) ...[
          const SizedBox(height: AppSpacing.gapContentsXl),
          Text(
            subText!,
            style: AppTypography.mediumH7.copyWith(
              color: AppColors.contentsTertiary,
            ),
          ),
        ],
      ],
    );
  }
}
