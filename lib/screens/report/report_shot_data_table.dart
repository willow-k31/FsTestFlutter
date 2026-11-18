import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'contents/report_shot_data_column.dart';
import 'report_shot_data_records_view.dart';

/// 내기록 표 (Figma conTable) — 왼쪽 항목 열(background/secondary, 안쪽 18, 화면 아래까지)
/// + 오른쪽 구질 열들(위 18, 가로 스크롤). 항목이 많으면 세로로도 스크롤
class ReportShotDataTable extends StatelessWidget {
  const ReportShotDataTable({
    super.key,
    required this.categoryTitleText,
    required this.rowList,
    required this.columnList,
  });

  /// 항목 열 맨 위 '구질'
  final String categoryTitleText;

  /// 항목 (비거리 (m) …)
  final List<ReportShotDataRowData> rowList;

  /// 구질 열
  final List<ReportShotDataColumnData> columnList;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    final labelStyle = AppTypography.boldH6.copyWith(
      color: AppColors.contentsSecondary,
    );
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 항목 열 — 글자 폭에 맞춤(hug)
                ColoredBox(
                  color: AppColors.backgroundSecondary,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.paddingGlobal,
                      AppSpacing.paddingGlobal,
                      AppSpacing.paddingGlobal,
                      AppSpacing.paddingGlobal + bottom,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: reportShotDataCellHeight,
                          child: Center(
                            child: Text(categoryTitleText, style: labelStyle),
                          ),
                        ),
                        for (final r in rowList)
                          SizedBox(
                            height: reportShotDataCellHeight,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(r.nameText, style: labelStyle),
                                const SizedBox(width: AppSpacing.gapContentsXs),
                                Text(
                                  r.unitText,
                                  style: AppTypography.regularC3.copyWith(
                                    color: AppColors.contentsSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(
                      top: AppSpacing.paddingGlobal,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final c in columnList)
                          ReportShotDataColumn(
                            titleText: c.titleText,
                            valueList: c.valueList,
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
