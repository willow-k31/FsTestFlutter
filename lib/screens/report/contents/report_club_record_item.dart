import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../components/row/app_row_card.dart';
import '../../../theme/app_tokens.dart';

/// 클럽 측정 한 줄 값 (Figma report/trainingList)
class ReportClubRecordItemData {
  const ReportClubRecordItemData({
    required this.dateText,
    required this.averageText,
    required this.clubText,
    required this.valueText,
    this.gradeIcon,
  });

  /// '12월 10일'
  final String dateText;

  /// '5구 평균'
  final String averageText;

  /// '7번 아이언'
  final String clubText;

  /// '110.9m'
  final String valueText;

  /// 등급 아이콘 경로 (scorecard/flGrade size=Md 30) — null 이면 없음
  final String? gradeIcon;
}

/// 클럽 측정 한 줄 — 허브 AppReportTrainingList 그대로 (카드 · 리플)
class ReportClubRecordItem extends StatelessWidget {
  const ReportClubRecordItem({super.key, required this.data, this.onTap});

  final ReportClubRecordItemData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppReportTrainingList(
      clubDate: data.dateText,
      swingCount: data.averageText,
      clubName: data.clubText,
      carryValue: data.valueText,
      grade: data.gradeIcon == null
          ? const SizedBox.shrink()
          : SvgPicture.asset(
              data.gradeIcon!,
              width: AppSize.iconLg,
              height: AppSize.iconLg,
            ),
      onTap: onTap,
    );
  }
}
