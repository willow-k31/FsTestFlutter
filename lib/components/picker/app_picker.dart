import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 값 고르기 — Figma Picker 페이지 (2251:3563).
///
/// Date
/// - pickerMonth (2251:3588) — ◀ 2026년 3월 ▶ · 화살표 16 · 간격 16 · 글자 bold/h4 밑줄. state Default | Disabled
/// - pickerWheel (2251:3597) — 폭 288 · 줄 48 × 3 · 열 간격 20. type 3Column(2 : 1 : 1) | 2Column(1.5 : 1)
/// Player (Tournament)
/// - controlPlayer (2251:3577) — − 24 · 원 48 · + 24 · 간격 16. state Default | Selected
///
/// 에셋: assets/app/picker/calendarBack.svg · calendarForward.svg · plus.svg · minus.svg

ColorFilter _tint(Color c) => ColorFilter.mode(c, BlendMode.srcIn);

/// Figma state — Default | Disabled
enum AppPickerMonthState { default_, disabled }

/// pickerMonth — 글자 bold/h4 16/24 밑줄 Default contents/primary · Disabled contents/tertiary.
/// 화살표 켜짐 contents/secondary · 꺼짐 border/primary. 시안 Default 는 앞 달만 켜져 있다
class AppPickerMonth extends StatelessWidget {
  const AppPickerMonth({
    super.key,
    this.state = AppPickerMonthState.default_,
    this.dateText = '2026년 3월',
    this.hasPrev = true,
    this.hasNext = false,
    this.onPrev,
    this.onNext,
    this.onTap,
  });

  final AppPickerMonthState state;
  final String dateText;

  /// 앞 · 다음 달로 갈 수 있는지 (개발 추가)
  final bool hasPrev;
  final bool hasNext;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;

  /// 글자를 누르면 — 보통 pickerWheel 을 연다 (개발 추가)
  final VoidCallback? onTap;

  Widget _arrow(String asset, String label, bool on, VoidCallback? onPressed) =>
      Semantics(
        button: true,
        enabled: on,
        label: label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: on ? onPressed : null,
          child: SvgPicture.asset(
            asset,
            width: 16,
            height: 16,
            colorFilter: _tint(
              on ? AppColors.contentsSecondary : AppColors.borderPrimary,
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final off = state == AppPickerMonthState.disabled;
    final color = off ? AppColors.contentsTertiary : AppColors.contentsPrimary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _arrow(
          'assets/app/picker/calendarBack.svg',
          '이전 달',
          !off && hasPrev,
          onPrev,
        ),
        const SizedBox(width: AppSpacing.gapContents3xl),
        GestureDetector(
          onTap: off ? null : onTap,
          child: Semantics(
            liveRegion: true,
            child: Text(
              dateText,
              style: AppTypography.boldH4.copyWith(
                color: color,
                decoration: TextDecoration.underline,
                decorationColor: color,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.gapContents3xl),
        _arrow(
          'assets/app/picker/calendarForward.svg',
          '다음 달',
          !off && hasNext,
          onNext,
        ),
      ],
    );
  }
}

/// Figma type — 3Column | 2Column
enum AppPickerWheelType { threeColumn, twoColumn }

/// 휠 열 하나 — 화면 낭독 이름(년 · 월 · 일) · 줄 · 고른 줄
class AppPickerWheelColumn {
  const AppPickerWheelColumn({
    required this.label,
    required this.items,
    required this.index,
  });

  final String label;
  final List<String> items;
  final int index;

  AppPickerWheelColumn copyWith({int? index}) => AppPickerWheelColumn(
    label: label,
    items: items,
    index: index ?? this.index,
  );
}

List<String> _range(int from, int to) => [
  for (var i = from; i <= to; i++) '$i',
];

/// 시안 값 — 년 2020 ~ 2035 · 월 1 ~ 12 · 일 1 ~ 31 (2026 · 4 · 4)
final appPickerSampleColumns = [
  AppPickerWheelColumn(label: '년', items: _range(2020, 2035), index: 6),
  AppPickerWheelColumn(label: '월', items: _range(1, 12), index: 3),
  AppPickerWheelColumn(label: '일', items: _range(1, 31), index: 3),
];

const _row = 48.0;

/// pickerWheel — 폭 부모 채움(시안 288) · surface/primary · 열 간격 20. 글자 regular/h8 14/20 contents/primary.
/// 가운데 줄 위아래 border/primary, 위아래 48 은 surface/primary 로 흐린다(시안 img/gra)
class AppPickerWheel extends StatelessWidget {
  const AppPickerWheel({
    super.key,
    this.type = AppPickerWheelType.threeColumn,
    this.columns,
    this.onChanged,
  });

  final AppPickerWheelType type;

  /// 열 내용 (개발 추가 — 비우면 [appPickerSampleColumns])
  final List<AppPickerWheelColumn>? columns;
  final void Function(int column, int index)? onChanged;

  @override
  Widget build(BuildContext context) {
    final three = type == AppPickerWheelType.threeColumn;
    final cols = (columns ?? appPickerSampleColumns)
        .take(three ? 3 : 2)
        .toList();
    final flex = three ? const [2, 1, 1] : const [3, 2];
    return Semantics(
      label: '날짜 고르기',
      child: SizedBox(
        height: _row * 3,
        child: Stack(
          children: [
            Row(
              children: [
                for (var c = 0; c < cols.length; c++) ...[
                  if (c > 0) const SizedBox(width: 20),
                  Expanded(
                    flex: flex[c],
                    child: _WheelColumn(
                      col: cols[c],
                      onPick: (i) => onChanged?.call(c, i),
                    ),
                  ),
                ],
              ],
            ),
            const _Fade(top: true),
            const _Fade(top: false),
          ],
        ),
      ),
    );
  }
}

class _Fade extends StatelessWidget {
  const _Fade({required this.top});

  final bool top;

  @override
  Widget build(BuildContext context) {
    final fade = [
      AppColors.surfacePrimary.withValues(alpha: 0),
      AppColors.surfacePrimary,
    ];
    return Positioned(
      left: 0,
      right: 0,
      top: top ? 0 : null,
      bottom: top ? null : 0,
      height: _row,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: top ? Alignment.bottomCenter : Alignment.topCenter,
              end: top ? Alignment.topCenter : Alignment.bottomCenter,
              colors: fade,
              stops: const [0, 0.9],
            ),
          ),
        ),
      ),
    );
  }
}

class _WheelColumn extends StatefulWidget {
  const _WheelColumn({required this.col, required this.onPick});

  final AppPickerWheelColumn col;
  final ValueChanged<int> onPick;

  @override
  State<_WheelColumn> createState() => _WheelColumnState();
}

class _WheelColumnState extends State<_WheelColumn> {
  late final FixedExtentScrollController _c = FixedExtentScrollController(
    initialItem: widget.col.index,
  );

  @override
  void didUpdateWidget(covariant _WheelColumn old) {
    super.didUpdateWidget(old);
    if (_c.hasClients && _c.selectedItem != widget.col.index) {
      _c.animateToItem(
        widget.col.index,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final col = widget.col;
    return Semantics(
      label: col.label,
      value: '${col.items[col.index]}${col.label}',
      increasedValue: col.index + 1 < col.items.length
          ? '${col.items[col.index + 1]}${col.label}'
          : null,
      decreasedValue: col.index > 0
          ? '${col.items[col.index - 1]}${col.label}'
          : null,
      onIncrease: col.index + 1 < col.items.length
          ? () => widget.onPick(col.index + 1)
          : null,
      onDecrease: col.index > 0 ? () => widget.onPick(col.index - 1) : null,
      child: Stack(
        children: [
          // 가운데 줄 — 위아래 border/primary 1
          Positioned(
            left: 0,
            right: 0,
            top: _row,
            height: _row,
            child: const IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.symmetric(
                    horizontal: BorderSide(color: AppColors.borderPrimary),
                  ),
                ),
              ),
            ),
          ),
          ExcludeSemantics(
            child: ListWheelScrollView.useDelegate(
              controller: _c,
              itemExtent: _row,
              diameterRatio: 1000, // 시안은 평평한 목록 — 둥글게 말지 않는다
              physics: const FixedExtentScrollPhysics(),
              onSelectedItemChanged: widget.onPick,
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: col.items.length,
                builder: (_, i) => Center(
                  child: Text(
                    col.items[i],
                    style: AppTypography.regularH8.copyWith(
                      color: AppColors.contentsPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Figma state — Default | Selected
enum AppControlPlayerState { default_, selected }

/// controlPlayer — − · 원 48 · + 간격 gap/contents/3xl 16. 원 Default border/primary 1 테두리 + contents/secondary ·
/// Selected contents/brand 채움 + 흰 글자. 숫자 bold/h4 16/24
class AppControlPlayer extends StatelessWidget {
  const AppControlPlayer({
    super.key,
    this.state,
    this.playerNum = 0,
    this.min = 0,
    this.max = 99,
    this.onChanged,
    this.label = '인원',
  });

  /// 비우면 playerNum 이 0 보다 크면 Selected (개발 추가)
  final AppControlPlayerState? state;
  final int playerNum;

  /// 줄이고 늘릴 수 있는 범위 (개발 추가)
  final int min;
  final int max;
  final ValueChanged<int>? onChanged;

  /// 화면 낭독용 이름 (개발 추가)
  final String label;

  /// − · + — 24 · contents/primary. 끝에 닿으면 40% (개발 추가 — 시안에 없는 상태)
  Widget _step(String asset, String name, bool on, int to) => Semantics(
    button: true,
    enabled: on,
    label: '$label $name',
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: on ? () => onChanged?.call(to) : null,
      child: Opacity(
        opacity: on ? 1 : 0.4,
        child: SvgPicture.asset(
          asset,
          width: 24,
          height: 24,
          colorFilter: _tint(AppColors.contentsPrimary),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final sel =
        (state ??
            (playerNum > 0
                ? AppControlPlayerState.selected
                : AppControlPlayerState.default_)) ==
        AppControlPlayerState.selected;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _step(
          'assets/app/picker/minus.svg',
          '줄이기',
          playerNum > min,
          playerNum - 1,
        ),
        const SizedBox(width: AppSpacing.gapContents3xl),
        Semantics(
          liveRegion: true,
          label: '$label $playerNum',
          child: AnimatedContainer(
            duration: const Duration(milliseconds: AppMotion.colorMs),
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: sel ? AppColors.contentsBrand : null,
              border: sel ? null : Border.all(color: AppColors.borderPrimary),
            ),
            child: Text(
              '$playerNum',
              style: AppTypography.boldH4.copyWith(
                color: sel
                    ? AppColors.contentsWhite
                    : AppColors.contentsSecondary,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.gapContents3xl),
        _step(
          'assets/app/picker/plus.svg',
          '늘리기',
          playerNum < max,
          playerNum + 1,
        ),
      ],
    );
  }
}
