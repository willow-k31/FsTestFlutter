import 'package:flutter/material.dart';

import '../../../theme/app_tokens.dart';

// ── 인터랙션 시작: 고르는 카드 리플 (motion-ripple · 색이 고른 상태를 따라감) ──
//
// 허브 AppCardInk 와 같은 InkRipple(시간 · 모양 · 눌림 색 없음)인데, 리플 색이 [isSelected] 를 실시간으로 따라간다.
// - 회색 칸을 가볍게 눌러 바로 초록이 되면 → 퍼지던 리플이 초록 리플로 바뀜
// - 눌렀는데 고른 상태가 안 바뀌면 → 회색 리플 그대로
// - 회색 칸을 꾹 누르는 동안 → 회색 리플, 손을 떼 초록이 되면 그때 초록 리플로
// - 초록 칸을 누르면 → 초록 리플
// 회색 바탕 AppRipple.onLight · 초록(action/primary) 바탕 AppRipple.onBrand

/// 고르는 카드(기록분석 · 클럽 통계 기록 카드)의 눌림 리플
class ReportSelectableInk extends StatefulWidget {
  const ReportSelectableInk({
    super.key,
    required this.isSelected,
    required this.child,
    this.onTap,
    this.padding = EdgeInsets.zero,
  });

  /// 지금 고른 칸인지 — 바뀌면 퍼지고 있는 리플 색도 바로 바뀐다
  final bool isSelected;
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  State<ReportSelectableInk> createState() => _ReportSelectableInkState();
}

class _ReportSelectableInkState extends State<ReportSelectableInk> {
  late final _color = ValueNotifier<Color>(_colorOf(widget.isSelected));
  late final _factory = _LiveColorRippleFactory(_color);

  static Color _colorOf(bool selected) =>
      selected ? AppRipple.onBrand : AppRipple.onLight;

  @override
  void didUpdateWidget(ReportSelectableInk old) {
    super.didUpdateWidget(old);
    // 고른 상태가 바뀌면 이미 퍼지고 있는 리플까지 새 색으로
    _color.value = _colorOf(widget.isSelected);
  }

  @override
  void dispose() {
    _color.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final inner = Padding(padding: widget.padding, child: widget.child);
    if (widget.onTap == null) return inner;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        splashFactory: _factory,
        splashColor: _color.value,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        child: inner,
      ),
    );
  }
}

/// InkRipple 을 만들되, [color] 가 바뀌면 살아 있는 리플의 색도 바꾼다
class _LiveColorRippleFactory extends InteractiveInkFeatureFactory {
  const _LiveColorRippleFactory(this.color);

  final ValueNotifier<Color> color;

  @override
  InteractiveInkFeature create({
    required MaterialInkController controller,
    required RenderBox referenceBox,
    required Offset position,
    required Color color,
    required TextDirection textDirection,
    bool containedInkWell = false,
    RectCallback? rectCallback,
    BorderRadius? borderRadius,
    ShapeBorder? customBorder,
    double? radius,
    VoidCallback? onRemoved,
  }) {
    late final InkRipple ripple;
    void follow() => ripple.color = this.color.value;
    ripple = InkRipple(
      controller: controller,
      referenceBox: referenceBox,
      position: position,
      color: this.color.value,
      textDirection: textDirection,
      containedInkWell: containedInkWell,
      rectCallback: rectCallback,
      borderRadius: borderRadius,
      customBorder: customBorder,
      radius: radius,
      onRemoved: () {
        this.color.removeListener(follow);
        onRemoved?.call();
      },
    );
    this.color.addListener(follow);
    return ripple;
  }
}

// ── 인터랙션 끝: 고르는 카드 리플 ──
