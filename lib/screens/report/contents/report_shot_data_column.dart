import 'package:flutter/material.dart';

import '../../../theme/app_tokens.dart';

/// 표 칸 높이 (Figma Cell h-56)
// 토큰 대기: 샷 데이터 표 칸 높이 56
const reportShotDataCellHeight = 56.0;

/// 구질 한 열 (Figma Data Column) — 좌우 12 · 칸 56
/// 맨 위 구질 이름 medium/h7, 아래 값 regular/h5 — 모두 contents/secondary 가운데
class ReportShotDataColumn extends StatelessWidget {
  const ReportShotDataColumn({
    super.key,
    required this.titleText,
    required this.valueList,
  });

  /// '스트레이트'
  final String titleText;

  /// 항목 순서대로 '194.4' · '60.7' …
  final List<String> valueList;

  @override
  Widget build(BuildContext context) {
    Widget cell(String text, TextStyle style) => SizedBox(
      height: reportShotDataCellHeight,
      child: Center(
        child: Text(
          text,
          maxLines: 1,
          softWrap: false,
          textAlign: TextAlign.center,
          style: style.copyWith(color: AppColors.contentsSecondary),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingContentsMd,
      ),
      child: IntrinsicWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            cell(titleText, AppTypography.mediumH7),
            for (final v in valueList) cell(v, AppTypography.regularH5),
          ],
        ),
      ),
    );
  }
}
