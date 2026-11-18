import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../components/container/app_container.dart';
import '../../components/divider/app_divider.dart';
import '../../components/scorecard/app_report_table.dart';
import '../../theme/app_tokens.dart';
import 'report_scorecard_detail_view.dart';

/// 라운드분석 (containerContentsDefault) — roundTableHeader → (dividerDefault → roundTableRow) 반복 → dividerDefault.
/// 분석을 못 하면(팀 · 9홀 미완주) 표 대신 안내 글 (regular/h5 contents/tertiary, 가운데 정렬)
class ReportScorecardDetailRound extends StatelessWidget {
  const ReportScorecardDetailRound({super.key, required this.data});

  final ReportScorecardDetailViewData data;

  // 토큰 대기: 평가 등급 아이콘 22 (scorecard/flGrade)
  static const _gradeSize = 22.0;

  @override
  Widget build(BuildContext context) {
    final empty = data.roundEmptyText;
    return AppContainer(
      titleText: data.roundTitleText,
      totalCount: data.roundCountText,
      hasSubText: false,
      hasIcon: false,
      contents: empty != null
          ? Align(
              alignment: Alignment.centerLeft,
              child: Text(
                empty,
                textAlign: TextAlign.center,
                style: AppTypography.regularH5.copyWith(
                  color: AppColors.contentsTertiary,
                ),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AppRoundTableHeader(),
                for (final r in data.roundList) ...[
                  const AppDivider(),
                  AppRoundTableRow(
                    state: r.isPending
                        ? AppRoundTableRowState.pending
                        : AppRoundTableRowState.default_,
                    textLabel: r.labelText,
                    userValue: r.userValueText,
                    userUnit: r.userUnitText,
                    avgValue: r.avgValueText,
                    avgUnit: r.avgUnitText,
                    grade: r.gradeIcon == null
                        ? null
                        : SvgPicture.asset(
                            r.gradeIcon!,
                            width: _gradeSize,
                            height: _gradeSize,
                          ),
                  ),
                ],
                const AppDivider(),
              ],
            ),
    );
  }
}
