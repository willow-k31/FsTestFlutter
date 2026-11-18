import 'package:flutter/material.dart';

import '../../../theme/app_tokens.dart';

/// 선택 리스트 콘텐츠 — 시안 시간 선택(924:2872) 계열.
/// usage.dart 의 호출 시그니처(items·selectedIndex·rowHeight·top/bottomPadding)를 따른다.
class AppCheckListContent extends StatelessWidget {
  const AppCheckListContent({
    super.key,
    required this.items,
    this.selectedIndex,
    this.onSelect,
    this.rowHeight = 46,
    this.topPadding = 0,
    this.bottomPadding = 0,
    this.gap = 0,
  });

  final List<String> items;
  final int? selectedIndex;

  /// 행 탭 콜백 — 선택 UI는 호출부가 selectedIndex로 제어한다
  final ValueChanged<int>? onSelect;
  final double rowHeight;
  final double topPadding;
  final double bottomPadding;

  /// 행 사이 간격 — 콘솔 리스트 `gap-contents-xl`(10)
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: topPadding, bottom: bottomPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0 && gap > 0) SizedBox(height: gap),
            InkWell(
              onTap: onSelect == null ? null : () => onSelect!(i),
              child: SizedBox(
                height: rowHeight,
                // 콘솔 렌더 기준: reg 16 contents/primary(선택도 동일) · 체크 16 brand 라벨 옆(gap 12)
                // ※ 콘솔 코드는 선택 행에 text-contents-brand 도 붙이지만 CSS 순서상 primary 가 이겨
                //   검정으로 보인다 — 코드 의도(초록) vs 표시(검정) 불일치는 Willow 피드백 항목.
                child: Row(
                  children: [
                    Text(
                      items[i],
                      style: AppTypography.boldH4.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColors.contentsPrimary,
                      ),
                    ),
                    if (i == selectedIndex) ...[
                      const SizedBox(width: AppSpacing.gapContents2xl),
                      const Icon(
                        Icons.check,
                        size: 16,
                        color: AppColors.actionPrimary,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
