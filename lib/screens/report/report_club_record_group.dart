import 'package:flutter/material.dart';

import '../../components/label/app_label.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_club_record_item.dart';
import 'report_club_record_view.dart';

/// 달 묶음 (Figma '2023년 12월') — labelDate → 12 → 줄(카드 사이 10)
class ReportClubRecordGroup extends StatelessWidget {
  const ReportClubRecordGroup({super.key, required this.data, this.onItemTap});

  final ReportClubRecordGroupData data;

  /// 줄 순서
  final ValueChanged<int>? onItemTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppLabel(
          type: AppLabelType.date,
          timeZone: data.dateText,
          rightText: data.countText,
          unit: data.unitText,
        ),
        const SizedBox(height: AppSpacing.gapContents2xl),
        for (var i = 0; i < data.itemList.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSpacing.gapContentsCard),
          ReportClubRecordItem(
            data: data.itemList[i],
            onTap: onItemTap == null ? null : () => onItemTap!(i),
          ),
        ],
      ],
    );
  }
}
