import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

/// 콘솔 `RowDescriptionSingle` (시안 `RowDiscriptionSingle` `3522:5445`) —
/// Contents 리스트 한 행. 불릿 '•' 를 폭 21 칸 가운데, 글자는 reg/h8 한 줄 ellipsis.
/// 행 높이 20.
///
/// 옛 구현은 3px 원을 코드로 그렸는데 콘솔은 글자 '•' 를 쓴다. 콘솔을 따른다.
class AppPopupRowDescriptionSingle extends StatelessWidget {
  const AppPopupRowDescriptionSingle({super.key, required this.text});

  final String text;

  /// 불릿 칸 폭 — 콘솔 `w-[21px]`
  static const bulletWidth = 21.0;

  @override
  Widget build(BuildContext context) {
    final style = AppTypography.regularH8.copyWith(
      color: AppColors.contentsPrimary,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: bulletWidth,
          child: Text('•', textAlign: TextAlign.center, style: style),
        ),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
      ],
    );
  }
}

/// Contents 슬롯에 꽂는 불릿 리스트 — 행 사이 gap/contents/lg 8.
/// max-h 280 은 [AppPopup] 이 건다. `scrollable` 이면 넘칠 때 스크롤,
/// 아니면 콘솔(overflow-hidden)처럼 잘린다.
class AppPopupRowDescriptionList extends StatelessWidget {
  const AppPopupRowDescriptionList({
    super.key,
    required this.items,
    this.scrollable = false,
  });

  final List<String> items;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final column = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSpacing.gapContentsLg),
          AppPopupRowDescriptionSingle(text: items[i]),
        ],
      ],
    );
    return scrollable ? SingleChildScrollView(child: column) : column;
  }
}

/// 라벨/값 한 줄 — 콘솔 Examples 의 InfoRow(시안 `Common/default/SubOneline`).
/// py 14 · gap 8 · 라벨 min-w 64 · reg/h5 행간 20 → 행 48. 값은 오른쪽 정렬 한 줄 ellipsis.
class AppPopupInfoRow extends StatelessWidget {
  const AppPopupInfoRow({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.paddingContentsLg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 64),
            child: Text(
              label,
              style: AppTypography.regularH5.copyWith(
                color: AppColors.contentsSecondary,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.gapContentsLg),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.regularH5.copyWith(
                color: AppColors.contentsPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
