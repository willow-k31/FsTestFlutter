import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import '../checkbox/app_checkbox.dart' show AppCheckState, AppCheckboxIcon;
import '../radio/app_radio.dart' show AppRadioIcon;
import '../toggle/app_toggle.dart'
    show
        AppToggleContents,
        AppToggleContentsType,
        AppToggleDefault,
        AppToggleOnOff,
        AppToggleSide;

/// FS 목록 한 줄 — Figma Row 페이지 › Common (35:7555) · Row › List(리스트형 한 줄).
///
/// - Default — common/default/{main|sub}{Oneline|Multiline}(Switch): 이름 · 값 · 화살표 / 스위치 / 토글
///   (main 이름 contents/primary · sub contents/secondary)
/// - W. Check — checkTerms · checkOneline · checkOption · checkMultiline
/// - W. Radio — radio · radioPhone · radioSheet
/// - Note
///
/// 행 폭은 부모를 채운다(시안 324 — 화면 좌우 18 안쪽).
/// 에셋: assets/app/row/ · assets/app/toggle/(체크 · 라디오)

const _dir = 'assets/app/row';

/// regular/h5 16 · 줄 높이 normal(20)
const _h5 = TextStyle(
  leadingDistribution: TextLeadingDistribution.even,
  fontFamily: AppTypography.family,
  fontSize: 16,
  fontWeight: FontWeight.w400,
  height: 1.25,
  letterSpacing: -0.3,
);

/// medium/h7 14 · 줄 높이 normal
const _h7 = TextStyle(
  leadingDistribution: TextLeadingDistribution.even,
  fontFamily: AppTypography.family,
  fontSize: 14,
  fontWeight: FontWeight.w500,
  height: 1.25,
  letterSpacing: -0.2,
);

/// arrow/title 16 — contents/tertiary
Widget _arrow() =>
    SvgPicture.asset('$_dir/titleForward.svg', width: 16, height: 16);

/// 누르는 행 — onTap 이 있으면 버튼으로 읽힌다
Widget _tap(Widget child, VoidCallback? onTap, {String? label}) => onTap == null
    ? child
    : Semantics(
        button: true,
        label: label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: child,
        ),
      );

// ── Default ──

/// main 이름 contents/primary · sub 이름 contents/secondary
enum AppRowLevel { main, sub }

/// Figma style — OnlyText | WithButton / Switch | Toggle (…Switch 세트)
enum AppRowStyle { onlyText, withButton, switch_, toggle }

/// Figma state — Default(값 contents/tertiary) | Focus(brand) | Filled(primary) | Slot(Oneline WithButton 만)
enum AppRowState { default_, focus, filled, slot }

/// common/default — 폭 부모 채움 · 간격 gap/contents/lg 8. 글 regular/h5 16.
/// Oneline 위아래 14(높이 48) · 이름 최소 64. Multiline WithButton · Switch 위아래 12, 이름 → 8 → subText(medium/h7 contents/tertiary).
/// 값 · 화살표 간격 4, 화살표 16 contents/tertiary
class AppRowDefault extends StatelessWidget {
  const AppRowDefault({
    super.key,
    this.level = AppRowLevel.main,
    this.multiline = false,
    this.style = AppRowStyle.onlyText,
    this.state = AppRowState.default_,
    this.label = '퍼팅 가이드',
    this.item = '퍼팅 가이드',
    this.hasItem = true,
    this.info =
        'InfoText InfoText InfoText InfoText InfoText InfoText InfoText InfoText',
    this.subText = '스크린 티 높이와 연동',
    this.hasArrow = true,
    this.slot,
    this.switchState = AppToggleOnOff.on,
    this.onSwitchChange,
    this.toggleSide = AppToggleSide.right,
    this.textL = '고정',
    this.textR = '버드뷰',
    this.onToggleChange,
    this.onTap,
  });

  final AppRowLevel level;
  final bool multiline;
  final AppRowStyle style;
  final AppRowState state;
  final String label;

  /// WithButton 값 (Figma item)
  final String item;
  final bool hasItem;

  /// OnlyText 값 — 오른쪽 정렬, Oneline 은 말줄임
  final String info;
  final String subText;
  final bool hasArrow;

  /// Slot 내용 — 비우면 시안 "홍길동 · 010-1234-5678"
  final Widget? slot;
  final AppToggleOnOff switchState;
  final ValueChanged<AppToggleOnOff>? onSwitchChange;
  final AppToggleSide toggleSide;
  final String textL;
  final String textR;
  final ValueChanged<AppToggleSide>? onToggleChange;
  final VoidCallback? onTap;

  static const _itemColor = {
    AppRowState.default_: AppColors.contentsTertiary,
    AppRowState.focus: AppColors.contentsBrand,
    AppRowState.filled: AppColors.contentsPrimary,
    AppRowState.slot: AppColors.contentsPrimary,
  };

  @override
  Widget build(BuildContext context) {
    final labelStyle = _h5.copyWith(
      color: level == AppRowLevel.sub
          ? AppColors.contentsSecondary
          : AppColors.contentsPrimary,
    );
    final control = style == AppRowStyle.switch_ || style == AppRowStyle.toggle;
    final twoLine = multiline && style != AppRowStyle.onlyText;

    final Widget name = twoLine
        ? Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: labelStyle),
                const SizedBox(height: AppSpacing.gapContentsLg),
                Text(
                  subText,
                  style: _h7.copyWith(color: AppColors.contentsTertiary),
                ),
              ],
            ),
          )
        : control
        ? Expanded(child: Text(label, style: labelStyle))
        : ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 64),
            child: Text(label, style: labelStyle, maxLines: 1),
          );

    Widget trailing;
    if (style == AppRowStyle.switch_) {
      trailing = AppToggleDefault(state: switchState, onChange: onSwitchChange);
    } else if (style == AppRowStyle.toggle) {
      trailing = AppToggleContents(
        type: AppToggleContentsType.textRound,
        state: toggleSide,
        textL: textL,
        textR: textR,
        onChange: onToggleChange,
      );
    } else if (style == AppRowStyle.onlyText) {
      trailing = Expanded(
        child: Row(
          children: [
            if (hasItem)
              Expanded(
                child: Text(
                  info,
                  textAlign: TextAlign.right,
                  maxLines: multiline ? null : 1,
                  overflow: multiline ? null : TextOverflow.ellipsis,
                  style: _h5.copyWith(color: AppColors.contentsPrimary),
                ),
              ),
          ],
        ),
      );
    } else if (state == AppRowState.slot) {
      trailing = Expanded(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Flexible(
              child:
                  slot ??
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '홍길동',
                        style: _h5.copyWith(color: AppColors.contentsPrimary),
                      ),
                      const SizedBox(width: AppSpacing.gapContentsXl),
                      Container(
                        width: 3,
                        height: 3,
                        decoration: const BoxDecoration(
                          color: AppColors.contentsTertiary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gapContentsXl),
                      Text(
                        '010-1234-5678',
                        style: _h5.copyWith(color: AppColors.contentsPrimary),
                      ),
                    ],
                  ),
            ),
            if (hasArrow) ...[
              const SizedBox(width: AppSpacing.gapContentsSm),
              _arrow(),
            ],
          ],
        ),
      );
    } else {
      final value = Text(
        item,
        textAlign: TextAlign.right,
        style: _h5.copyWith(color: _itemColor[state]),
      );
      final row = Row(
        mainAxisSize: twoLine ? MainAxisSize.min : MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (hasItem) twoLine ? value : Flexible(child: value),
          const SizedBox(width: AppSpacing.gapContentsSm),
          _arrow(),
        ],
      );
      trailing = twoLine ? row : Expanded(child: row);
    }

    final body = ConstrainedBox(
      constraints: BoxConstraints(minHeight: twoLine ? 0 : 48),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: twoLine
              ? AppSpacing.paddingContentsMd
              : AppSpacing.paddingContentsLg,
        ),
        child: Row(
          crossAxisAlignment: multiline
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            name,
            const SizedBox(width: AppSpacing.gapContentsLg),
            trailing,
          ],
        ),
      ),
    );
    return control ? body : _tap(body, onTap, label: label);
  }
}

// ── W. Check ──

/// 체크 행 — 행 전체가 체크박스 하나
class _CheckRow extends StatelessWidget {
  const _CheckRow({
    required this.hasCheckbox,
    required this.checked,
    required this.onChanged,
    required this.label,
    required this.gap,
    required this.child,
    this.trailing,
    this.top = false,
  });

  final bool hasCheckbox;
  final AppCheckState checked;
  final ValueChanged<AppCheckState>? onChanged;
  final String label;
  final double gap;
  final Widget child;
  final Widget? trailing;
  final bool top;

  @override
  Widget build(BuildContext context) {
    final main = Semantics(
      checked: hasCheckbox ? checked == AppCheckState.on : null,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged?.call(
          checked == AppCheckState.on ? AppCheckState.off : AppCheckState.on,
        ),
        child: Row(
          crossAxisAlignment: top
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            if (hasCheckbox) ...[
              AppCheckboxIcon(state: checked),
              SizedBox(width: gap),
            ],
            Expanded(child: child),
          ],
        ),
      ),
    );
    final row = Row(
      crossAxisAlignment: top
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Expanded(child: main),
        if (trailing != null) ...[
          const SizedBox(width: AppSpacing.gapContentsXl),
          trailing!,
        ],
      ],
    );
    return top ? row : SizedBox(height: 48, child: row);
  }
}

/// common/checkTerms — 약관 행. 높이 48 · 체크박스 24 → 10 → 글 bold/h4 16/24 → 4 → 화살표 16.
/// 체크박스는 늘 있다. 화살표는 약관 보기 — 체크와 따로 누른다
class AppRowCheckTerms extends StatelessWidget {
  const AppRowCheckTerms({
    super.key,
    this.textTitle = 'text main',
    this.hasArrow = true,
    this.checked = AppCheckState.on,
    this.onChanged,
    this.onArrowTap,
  });

  final String textTitle;
  final bool hasArrow;

  /// 체크 상태 (개발 추가 — 시안 On)
  final AppCheckState checked;
  final ValueChanged<AppCheckState>? onChanged;

  /// 약관 보기 (개발 추가)
  final VoidCallback? onArrowTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Row(
        children: [
          Flexible(
            child: Semantics(
              checked: checked == AppCheckState.on,
              label: textTitle,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged?.call(
                  checked == AppCheckState.on
                      ? AppCheckState.off
                      : AppCheckState.on,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppCheckboxIcon(state: checked),
                    const SizedBox(width: AppSpacing.gapContentsXl),
                    Flexible(
                      child: Text(
                        textTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.boldH4.copyWith(
                          color: AppColors.contentsPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (hasArrow) ...[
            const SizedBox(width: AppSpacing.gapContentsSm),
            _tap(_arrow(), onArrowTap, label: '$textTitle 보기'),
          ],
        ],
      ),
    );
  }
}

/// common/checkOneline — 고르는 목록(여러 개). 높이 48 · 체크박스 24 → 10 → 글 regular/h5 16
class AppRowCheckOneline extends StatelessWidget {
  const AppRowCheckOneline({
    super.key,
    this.textTitle = 'text main',
    this.checked = AppCheckState.on,
    this.onChanged,
  });

  final String textTitle;
  final AppCheckState checked;
  final ValueChanged<AppCheckState>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: checked == AppCheckState.on,
      label: textTitle,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged?.call(
          checked == AppCheckState.on ? AppCheckState.off : AppCheckState.on,
        ),
        child: SizedBox(
          height: 48,
          child: Row(
            children: [
              AppCheckboxIcon(state: checked),
              const SizedBox(width: AppSpacing.gapContentsXl),
              Flexible(
                child: Text(
                  textTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: _h5.copyWith(color: AppColors.contentsPrimary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// common/checkOption — 체크박스 → 글(flex) → 값 contents/brand + 화살표
class AppRowCheckOption extends StatelessWidget {
  const AppRowCheckOption({
    super.key,
    this.textTitle = 'text main',
    this.textOption = 'Text',
    this.hasCheckbox = true,
    this.checked = AppCheckState.on,
    this.onChanged,
    this.onOptionTap,
  });

  final String textTitle;
  final String textOption;
  final bool hasCheckbox;
  final AppCheckState checked;
  final ValueChanged<AppCheckState>? onChanged;
  final VoidCallback? onOptionTap;

  @override
  Widget build(BuildContext context) {
    return _CheckRow(
      hasCheckbox: hasCheckbox,
      checked: checked,
      onChanged: onChanged,
      label: textTitle,
      gap: AppSpacing.gapContentsXl,
      trailing: _tap(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              textOption,
              style: _h5.copyWith(color: AppColors.contentsBrand),
            ),
            const SizedBox(width: AppSpacing.gapContentsSm),
            _arrow(),
          ],
        ),
        onOptionTap,
        label: textOption,
      ),
      child: Text(
        textTitle,
        style: _h5.copyWith(color: AppColors.contentsPrimary),
      ),
    );
  }
}

/// common/checkMultiline — 체크박스 → 16 → 글 묶음(제목 min 24 → 8 → 보조 medium/h7 contents/brand)
class AppRowCheckMultiline extends StatelessWidget {
  const AppRowCheckMultiline({
    super.key,
    this.textTitle = 'text main',
    this.textSub = 'text sub',
    this.hasCheckbox = true,
    this.checked = AppCheckState.on,
    this.onChanged,
  });

  final String textTitle;
  final String textSub;
  final bool hasCheckbox;
  final AppCheckState checked;
  final ValueChanged<AppCheckState>? onChanged;

  @override
  Widget build(BuildContext context) {
    return _CheckRow(
      hasCheckbox: hasCheckbox,
      checked: checked,
      onChanged: onChanged,
      label: '$textTitle, $textSub',
      gap: AppSpacing.gapContents3xl,
      top: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 24),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                textTitle,
                style: _h5.copyWith(color: AppColors.contentsPrimary),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.gapContentsLg),
          Text(textSub, style: _h7.copyWith(color: AppColors.contentsBrand)),
        ],
      ),
    );
  }
}

// ── W. Radio ──

Widget _radioRow({
  required bool selected,
  required VoidCallback? onSelect,
  required String label,
  required Widget child,
}) => Semantics(
  inMutuallyExclusiveGroup: true,
  checked: selected,
  label: label,
  child: GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: onSelect,
    child: SizedBox(height: 48, child: child),
  ),
);

/// common/radio — 높이 48 · 라디오 24 → 10 → regular/h5
class AppRowRadio extends StatelessWidget {
  const AppRowRadio({
    super.key,
    this.rowTitleMain = 'text main',
    this.hasRadio = true,
    this.selected = true,
    this.onSelect,
  });

  final String rowTitleMain;
  final bool hasRadio;

  /// 고름 (개발 추가 — 시안 On)
  final bool selected;
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context) => _radioRow(
    selected: selected,
    onSelect: onSelect,
    label: rowTitleMain,
    child: Row(
      children: [
        if (hasRadio) ...[
          AppRadioIcon(state: selected ? AppCheckState.on : AppCheckState.off),
          const SizedBox(width: AppSpacing.gapContentsXl),
        ],
        Text(
          rowTitleMain,
          style: _h5.copyWith(color: AppColors.contentsPrimary),
        ),
      ],
    ),
  );
}

/// common/radioPhone — 높이 48 · [구분 bold/h4 contents/tertiary 폭 60 → 16 → 번호 medium/h9 16/22] → 10 → 라디오(오른쪽)
class AppRowRadioPhone extends StatelessWidget {
  const AppRowRadioPhone({
    super.key,
    this.textOption = 'Text',
    this.textTitle = 'text main',
    this.hasRadio = true,
    this.selected = false,
    this.onSelect,
  });

  final String textOption;
  final String textTitle;
  final bool hasRadio;

  /// 고름 (개발 추가 — 시안 Off)
  final bool selected;
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context) => _radioRow(
    selected: selected,
    onSelect: onSelect,
    label: '$textOption $textTitle',
    child: Row(
      children: [
        SizedBox(
          width: 60,
          child: Text(
            textOption,
            style: AppTypography.boldH4.copyWith(
              color: AppColors.contentsTertiary,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.gapContents3xl),
        Expanded(
          child: Text(
            textTitle,
            style: const TextStyle(
              leadingDistribution: TextLeadingDistribution.even,
              fontFamily: AppTypography.family,
              fontSize: 16,
              fontWeight: FontWeight.w500,
              height: 22 / 16,
              letterSpacing: -0.3,
              color: AppColors.contentsPrimary,
            ),
          ),
        ),
        if (hasRadio) ...[
          const SizedBox(width: AppSpacing.gapContentsXl),
          AppRadioIcon(state: selected ? AppCheckState.on : AppCheckState.off),
        ],
      ],
    ),
  );
}

/// common/radioSheet — 하나 고르는 목록(주로 바텀시트). 높이 48 · 글 regular/h5 16 → 12 → 체크 16.
/// 체크는 고른 행에만 보인다. 동작은 라디오
class AppRowRadioSheet extends StatelessWidget {
  const AppRowRadioSheet({
    super.key,
    this.textTitle = 'text main',
    this.selected = true,
    this.onSelect,
  });

  final String textTitle;
  final bool selected;
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context) => _radioRow(
    selected: selected,
    onSelect: onSelect,
    label: textTitle,
    child: Row(
      children: [
        Flexible(
          child: Text(
            textTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _h5.copyWith(color: AppColors.contentsPrimary),
          ),
        ),
        const SizedBox(width: AppSpacing.gapContents2xl),
        AnimatedOpacity(
          opacity: selected ? 1 : 0,
          duration: const Duration(milliseconds: 150),
          child: SvgPicture.asset('$_dir/rowCheck.svg', width: 16, height: 16),
        ),
      ],
    ),
  );
}

// ── Note ──

/// common/note — 점 칸 3 × 18(점 3 contents/secondary) → 10 → medium/c1 12/18 contents/secondary
class AppRowNote extends StatelessWidget {
  const AppRowNote({
    super.key,
    this.textContainer = 'Text Container Text Container',
  });

  final String textContainer;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: 3,
        height: 18,
        child: Center(
          child: Container(
            width: 3,
            height: 3,
            decoration: const BoxDecoration(
              color: AppColors.contentsSecondary,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
      const SizedBox(width: AppSpacing.gapContentsXl),
      Expanded(
        child: Text(
          textContainer,
          style: AppTypography.mediumC1.copyWith(
            color: AppColors.contentsSecondary,
          ),
        ),
      ),
    ],
  );
}
