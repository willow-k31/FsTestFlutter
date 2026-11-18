import 'package:flutter/material.dart';

import '../../../theme/app_tokens.dart';

/// 안내문 콘텐츠 — 약관·안내 문구용 단순 텍스트 블록.
class AppInfoTextContent extends StatelessWidget {
  const AppInfoTextContent({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.paddingContentsXl,
      ),
      child: Text(
        text,
        style: AppTypography.regularH11.copyWith(
          color: AppColors.contentsSecondary,
        ),
      ),
    );
  }
}
