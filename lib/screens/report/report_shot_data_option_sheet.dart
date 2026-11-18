import 'package:flutter/material.dart';

import '../../components/bottom_sheet/app_bottom_sheet.dart';
import '../../components/bottom_sheet/app_bottom_sheet_header.dart';
import '../../components/row/app_row.dart';
import '../../theme/app_tokens.dart';
import 'report_home_option_sheet.dart' show ReportHomeOptionData;

/// 샷 데이터 고르기 시트 값 — Figma …_compare_sheet_level(등급) · …_compare_sheet_club(클럽)
class ReportShotDataOptionSheetData {
  const ReportShotDataOptionSheetData({
    this.titleText,
    required this.optionList,
  });

  /// '클럽' — null 이면 제목 · 닫기 없는 시트 (등급 시트: bottomsheetHandle Thin)
  final String? titleText;

  /// 줄 (리포트 홈 고르기 시트와 같은 값)
  final List<ReportHomeOptionData> optionList;
}

/// 등급 · 클럽 고르기 바텀시트 — AppBottomSheet (아래 버튼 없음)
/// 등급: headerType handle · 핸들바 없음(Thin 20) · maxHeight option 482
/// 클럽: header · 핸들바 · 제목 · 닫기 · maxHeight document 630
/// 콘텐츠: 위 20 · 아래 40 · 줄(AppRowRadioSheet 48) 사이 10 (리포트 홈 고르기 시트와 같음)
class ReportShotDataOptionSheet extends StatelessWidget {
  const ReportShotDataOptionSheet({
    super.key,
    required this.data,
    this.onOptionTap,
    this.onCloseTap,
  });

  final ReportShotDataOptionSheetData data;

  /// 줄 (순서)
  final ValueChanged<int>? onOptionTap;

  /// 오른쪽 위 닫기 (제목 있는 시트)
  final VoidCallback? onCloseTap;

  @override
  Widget build(BuildContext context) {
    final hasTitle = data.titleText != null;
    return AppBottomSheet(
      headerType: hasTitle
          ? AppBottomSheetHeaderType.header
          : AppBottomSheetHeaderType.handle,
      hasHandlebar: hasTitle,
      titleText: data.titleText,
      hasBtnR: hasTitle,
      hasBottomBtn: false,
      maxHeight: hasTitle
          ? AppBottomSheetMaxHeight.document
          : AppBottomSheetMaxHeight.option,
      // 시안: 넘치는 줄에 흐림 없음
      contentFade: false,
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
