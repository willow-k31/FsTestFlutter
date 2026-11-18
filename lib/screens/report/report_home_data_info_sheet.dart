import 'package:flutter/material.dart';

import '../../components/bottom_sheet/app_bottom_sheet.dart';
import '../../theme/app_tokens.dart';

/// 데이터 집계 안내 한 묶음 — 굵은 제목 + 설명 줄들
class ReportHomeDataInfoData {
  const ReportHomeDataInfoData({
    required this.titleText,
    required this.descriptionList,
  });

  /// 'Friends Screen Q, T2'
  final String titleText;

  /// 설명 줄 — 시안은 줄마다 따로 된 글 (사이 6)
  final List<String> descriptionList;
}

/// 데이터 집계 시트 값 — Figma …_sheet_dataInfo
class ReportHomeDataInfoSheetData {
  const ReportHomeDataInfoSheetData({
    required this.titleText,
    required this.infoList,
  });

  /// '데이터 집계'
  final String titleText;
  final List<ReportHomeDataInfoData> infoList;
}

/// 데이터 집계 바텀시트 — AppBottomSheet (핸들바 없음 · 닫기, 아래 버튼 없음)
/// 콘텐츠: 위 20 · 아래 40(screen-bottom, 11-18) · 사이 10, 제목 bold/h4 · 설명 regular/h5 (설명 줄 사이 6)
/// 허브에 없는 구조(굵은 제목 + 설명 두 줄)라 화면 부분으로 그림 (12 known-issues "데이터 집계 시트")
class ReportHomeDataInfoSheet extends StatelessWidget {
  const ReportHomeDataInfoSheet({
    super.key,
    required this.data,
    this.onCloseTap,
  });

  final ReportHomeDataInfoSheetData data;

  /// 오른쪽 위 닫기
  final VoidCallback? onCloseTap;

  @override
  Widget build(BuildContext context) {
    final textColor = AppColors.contentsPrimary;
    return AppBottomSheet(
      titleText: data.titleText,
      // 시안(11-18): 데이터 집계 시트는 핸들바 없음 (제품 · 횟수 시트는 있음)
      hasHandlebar: false,
      hasBottomBtn: false,
      maxHeight: AppBottomSheetMaxHeight.document,
      onBtnR: onCloseTap,
      content: Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.paddingContainerSm,
          bottom: AppSpacing.paddingScreenBottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < data.infoList.length; i++) ...[
              if (i > 0) const SizedBox(height: AppSpacing.gapContentsXl),
              Text(
                data.infoList[i].titleText,
                style: AppTypography.boldH4.copyWith(color: textColor),
              ),
              const SizedBox(height: AppSpacing.gapContentsXl),
              for (
                var j = 0;
                j < data.infoList[i].descriptionList.length;
                j++
              ) ...[
                if (j > 0) const SizedBox(height: AppSpacing.gapContentsMd),
                Text(
                  data.infoList[i].descriptionList[j],
                  style: AppTypography.regularH5.copyWith(color: textColor),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
