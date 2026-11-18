import 'package:flutter/material.dart';

import '../../components/bottom_sheet/app_bottom_sheet.dart';
import '../../components/row/app_row.dart';
import '../../theme/app_tokens.dart';

/// 고르기 시트 한 줄 (common/radioSheet)
class ReportHomeOptionData {
  const ReportHomeOptionData({required this.text, this.isChecked = false});

  /// '프렌즈 스크린 Q' · '최근 5회'
  final String text;
  final bool isChecked;
}

/// 고르기 시트 값 — Figma …_sheet_product(제품 선택) · …_sheet_count(횟수 선택)
class ReportHomeOptionSheetData {
  const ReportHomeOptionSheetData({
    required this.titleText,
    required this.optionList,
  });

  /// '제품 선택' · '횟수 선택'
  final String titleText;
  final List<ReportHomeOptionData> optionList;
}

/// 제품 · 횟수 고르기 바텀시트 — AppBottomSheet (핸들바 · 닫기, 아래 버튼 없음)
/// 콘텐츠: 위 20 · 아래 40 · 줄(AppRowRadioSheet 48) 사이 10
class ReportHomeOptionSheet extends StatelessWidget {
  const ReportHomeOptionSheet({
    super.key,
    required this.data,
    this.onOptionTap,
    this.onCloseTap,
  });

  final ReportHomeOptionSheetData data;

  /// 줄 (순서)
  final ValueChanged<int>? onOptionTap;

  /// 오른쪽 위 닫기
  final VoidCallback? onCloseTap;

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      titleText: data.titleText,
      hasBottomBtn: false,
      onBtnR: onCloseTap,
      content: Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.paddingContainerSm,
          // 시안(11-18): 아래 40 (padding/screen-bottom)
          bottom: AppSpacing.paddingScreenBottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < data.optionList.length; i++) ...[
              if (i > 0) const SizedBox(height: AppSpacing.gapContentsXl),
              AppRowRadioSheet(
                textTitle: data.optionList[i].text,
                selected: data.optionList[i].isChecked,
                onSelect: onOptionTap == null ? null : () => onOptionTap!(i),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
