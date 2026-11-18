import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

/// FS 라벨 — Figma `LabelContents(3522:5673) | LabelSort(3366:27) | LabelDate(3366:24)`.
///
/// **변수명은 디자인 콘솔(Figma 변형 속성)을 그대로 따른다.**
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
///
///   디자인 변수 : type(contents|sort|date) · titleText · hasCount · hasUnit ·
///                labelTitle · hasSort · sortText · timeZone · rightText · count · unit
///   개발 추가   : onSortTap
///
/// 실측 (Willow React 구현 기준):
///   contents — bold/h2 타이틀 + TotalCount(reg/h3 · contents/brand), gap/contents/md 6
///   sort     — reg/h8 라벨+개수(contents/secondary), 우측 정렬 텍스트 + arrow 12(gray/500)
///   date     — bold/h6 양끝 정렬(contents/secondary)
///   개수·단위는 gap 없이 붙고, 순수 숫자는 천 단위 쉼표 자동
enum AppLabelType { contents, sort, date }

class AppLabel extends StatelessWidget {
  const AppLabel({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.type = AppLabelType.contents,
    this.titleText = 'Contents Title',
    this.hasCount = true,
    this.hasUnit = true,
    this.labelTitle = '코스',
    this.hasSort = true,
    this.sortText = '최신순',
    this.timeZone = '2024년 4월',
    this.rightText = '3',
    this.count,
    this.unit,
    // ── 개발 추가 ──
    this.onSortTap,
  });

  /// 디자인 콘솔 `type`
  final AppLabelType type;

  /// 디자인 콘솔 `titleText` — contents 전용, bold/h2
  final String titleText;

  /// 디자인 콘솔 `hasCount` / `hasUnit` — contents 전용
  final bool hasCount;
  final bool hasUnit;

  /// 디자인 콘솔 `labelTitle` — sort 전용, reg/h8
  final String labelTitle;

  /// 디자인 콘솔 `hasSort` / `sortText` — sort 전용
  final bool hasSort;
  final String sortText;

  /// 디자인 콘솔 `timeZone` / `rightText` — date 전용, bold/h6
  final String timeZone;
  final String rightText;

  /// 디자인 콘솔 `count` / `unit` — null 이면 타입별 기본값
  /// (contents "3"/"회" · sort "438"/"개" · date "회")
  final String? count;
  final String? unit;

  /// 개발 추가 — 정렬 텍스트 탭. 디자인에는 표시 여부만 있다.
  final VoidCallback? onSortTap;

  /// arrow/sort 색 — contents/secondary (gray/500)
  static const _sortArrowColor = AppColors.contentsSecondary;

  /// 천 단위 쉼표. 숫자로 읽히지 않으면 입력 그대로.
  static String formatCount(String value) {
    final digits = value.replaceAll(',', '').trim();
    if (!RegExp(r'^\d+$').hasMatch(digits)) return value;
    final buf = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buf.write(',');
      buf.write(digits[i]);
    }
    return buf.toString();
  }

  String get _count => formatCount(
    count ??
        switch (type) {
          AppLabelType.sort => '438',
          _ => '3',
        },
  );
  String get _unit =>
      unit ??
      switch (type) {
        AppLabelType.sort => '개',
        _ => '회',
      };

  @override
  Widget build(BuildContext context) {
    return switch (type) {
      AppLabelType.contents => _contents(),
      AppLabelType.sort => _sort(),
      AppLabelType.date => _date(),
    };
  }

  /// LabelContents — 타이틀(bold/h2) + gap 6 + 개수(reg/h3 brand)
  Widget _contents() {
    return Row(
      children: [
        Flexible(
          child: Text(
            titleText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.boldH2.copyWith(
              color: AppColors.contentsPrimary,
            ),
          ),
        ),
        if (hasCount) ...[
          const SizedBox(width: AppSpacing.gapContentsMd),
          Text(
            hasUnit ? '$_count$_unit' : _count,
            style: AppTypography.regularH3L18.copyWith(
              color: AppColors.actionPrimary,
            ),
          ),
        ],
      ],
    );
  }

  /// LabelSort — 라벨+개수(reg/h8 secondary, gap 4) | 정렬 텍스트 + arrow 12
  Widget _sort() {
    final style = AppTypography.regularH8.copyWith(
      color: AppColors.contentsSecondary,
    );
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  labelTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style,
                ),
              ),
              const SizedBox(width: AppSpacing.gapContentsSm),
              Text('$_count$_unit', style: style),
            ],
          ),
        ),
        if (hasSort)
          GestureDetector(
            onTap: onSortTap,
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(sortText, style: style),
                const SizedBox(width: AppSpacing.gapContentsSm),
                const Icon(Icons.expand_more, size: 12, color: _sortArrowColor),
              ],
            ),
          ),
      ],
    );
  }

  /// LabelDate — 기간 | 개수+단위, 양끝 정렬, bold/h6 secondary
  Widget _date() {
    final style = AppTypography.boldH6.copyWith(
      color: AppColors.contentsSecondary,
    );
    return Row(
      children: [
        Expanded(child: Text(timeZone, style: style)),
        Text('${formatCount(rightText)}$_unit', style: style),
      ],
    );
  }
}
