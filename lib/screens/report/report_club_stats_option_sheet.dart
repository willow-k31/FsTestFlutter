import 'package:flutter/material.dart';

import '../../components/bottom_sheet/app_bottom_sheet.dart';
import '../../components/bottom_sheet/app_bottom_sheet_header.dart';
import '../../components/row/app_row.dart';
import '../../theme/app_tokens.dart';
import 'report_home_option_sheet.dart';

/// 고르기 시트 값 — Figma …_sidespin_sheet_count(횟수) · …_sidespin_sheet_handle(클럽)
/// 제목 없이 줄만 있음 (줄 한 개 모양은 리포트 홈 시트와 같은 common/radioSheet)
class ReportClubStatsOptionSheetData {
  const ReportClubStatsOptionSheetData({required this.optionList});

  /// '최근 5회' · '드라이버'
  final List<ReportHomeOptionData> optionList;
}

/// 클럽 · 횟수 고르기 바텀시트 — AppBottomSheet (headerType handle · barSize Thin 20,
/// 제목 · 닫기 · 아래 버튼 없음). 콘텐츠: 위 20 · 아래 40 · 줄(AppRowRadioSheet 48) 사이 10
/// 최대 높이: 시안(11-18) 클럽 시트가 9줄 · 높이 592 로 option 482 를 넘음 → document 630 으로 둠
/// (허브 규칙 '옵션 시트 최대 482' 와 다름 — 시안 확인 필요). 넘치면 콘텐츠 스크롤
class ReportClubStatsOptionSheet extends StatelessWidget {
  const ReportClubStatsOptionSheet({
    super.key,
    required this.data,
    this.onOptionTap,
  });

  final ReportClubStatsOptionSheetData data;

  /// 줄 (순서)
  final ValueChanged<int>? onOptionTap;

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      headerType: AppBottomSheetHeaderType.handle,
      hasHandlebar: false,
      hasBtnR: false,
      hasBottomBtn: false,
      maxHeight: AppBottomSheetMaxHeight.document,
      // 시안: 넘치는 줄에 흐림 없음
      contentFade: false,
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
