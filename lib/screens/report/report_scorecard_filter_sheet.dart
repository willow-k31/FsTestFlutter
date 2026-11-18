import 'package:flutter/material.dart';

import '../../components/bottom_sheet/app_bottom_sheet.dart';
import '../../components/row/app_row.dart';
import '../../theme/app_tokens.dart';

/// 유형 · 제품 시트 값 — Figma …_Scorecard_list_sheet_type (37869:28327) ·
/// …_sheet_product (37869:28374)
class ReportScorecardFilterSheetData {
  const ReportScorecardFilterSheetData({
    required this.titleText,
    required this.optionList,
    required this.checkedList,
  });

  /// 시트 제목 '유형' · '제품'
  final String titleText;

  /// 고를 항목 '전체' · '스트로크' … / '전체' · 'Q' · 'T2' · 'FA'
  final List<String> optionList;

  /// 항목별 체크 (optionList 와 같은 길이)
  final List<bool> checkedList;

  /// 체크만 바꾼 값 (미리보기 반응용)
  ReportScorecardFilterSheetData copyWith({List<bool>? checkedList}) =>
      ReportScorecardFilterSheetData(
        titleText: titleText,
        optionList: optionList,
        checkedList: checkedList ?? this.checkedList,
      );
}

/// 유형 · 제품 고르기 바텀시트 — AppBottomSheet (핸들바 · 닫기, 하단 버튼 없음)
/// 목록: common/radioSheet (높이 48 · 사이 10), 위 20 · 아래 40
class ReportScorecardFilterSheet extends StatelessWidget {
  const ReportScorecardFilterSheet({
    super.key,
    required this.data,
    this.onOptionTap,
    this.onCloseTap,
  });

  final ReportScorecardFilterSheetData data;

  /// 항목 순서
  final ValueChanged<int>? onOptionTap;
  final VoidCallback? onCloseTap;

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      titleText: data.titleText,
      hasBottomBtn: false,
      maxHeight: AppBottomSheetMaxHeight.option,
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
                textTitle: data.optionList[i],
                selected: data.checkedList[i],
                onSelect: onOptionTap == null ? null : () => onOptionTap!(i),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 시트를 화면 위에 띄운 모습 — 딤(transparent/dim) + 아래 붙은 시트.
/// 앱에서는 AppBottomSheet.show 가 딤을 그림. 미리보기 · 골든에서 목록 위에 겹칠 때 씀
class ReportScorecardSheetLayer extends StatelessWidget {
  const ReportScorecardSheetLayer({
    super.key,
    required this.sheet,
    this.onDimTap,
  });

  final Widget sheet;
  final VoidCallback? onDimTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: onDimTap,
              child: const ColoredBox(color: AppColors.transparentDim),
            ),
          ),
          Align(alignment: Alignment.bottomCenter, child: sheet),
        ],
      ),
    );
  }
}
