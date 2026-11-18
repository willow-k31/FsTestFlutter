import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import '../checkbox/app_checkbox.dart';
import '../radio/app_radio.dart';

/// FS 스위치 — Figma Switch 페이지 (2252:7081).
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
///
/// - Toggle - Default  : toggleDefault (2163:4323)
/// - Toggle - Text     : toggleText (2163:4413)
/// - Toggle - Contents : toggleTextSquare (3527:5754) · toggleTextRound (3527:5710) · toggleIconRound (3527:5753)
/// - With Check / Radio: toggleCheckSquare (2163:4334)

const _kColorDuration = Duration(milliseconds: AppMotion.colorMs);

// ─────────────────────────────────────────────
// AppToggleDefault — size(default 48×30|sm 36×20) · state(on|off)
//   트랙 radius/full · 안쪽 2. off action/secondary · on action/primary.
//   손잡이 흰색 원, 그림자 흐림 6(off 검정 5% · on 20%).
//   손잡이는 Figma 스토리보드(4057:5549)대로 트랙 끝에 닿았다(+2) 2 되돌아온 뒤 제자리 — 150 · 100 · 50ms ease-in-out.
//   트랙 색 · 그림자는 첫 구간 150ms 에 함께 바뀐다
// ─────────────────────────────────────────────
enum AppToggleOnOff { on, off }

/// 디자인 콘솔 size — default 48×30 · sm 36×20
enum AppToggleDefaultSize { default_, sm }

class AppToggleDefault extends StatefulWidget {
  const AppToggleDefault({
    super.key,
    this.size = AppToggleDefaultSize.default_,
    this.state = AppToggleOnOff.off,
    this.onChange,
  });

  final AppToggleDefaultSize size;
  final AppToggleOnOff state;

  /// 누를 때 다음 상태 (개발 추가)
  final ValueChanged<AppToggleOnOff>? onChange;

  @override
  State<AppToggleDefault> createState() => _AppToggleDefaultState();
}

class _AppToggleDefaultState extends State<AppToggleDefault>
    with SingleTickerProviderStateMixin {
  static const _total =
      AppMotion.switchOverMs + AppMotion.switchBackMs + AppMotion.switchRestMs;

  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: _total),
  );
  late Animation<double> _x;

  ({double track, double knob, double travel}) get _s =>
      widget.size == AppToggleDefaultSize.default_
      ? (track: 48, knob: 26, travel: 48 - 4 - 26)
      : (track: 36, knob: 16, travel: 36 - 4 - 16);

  bool get _on => widget.state == AppToggleOnOff.on;

  @override
  void initState() {
    super.initState();
    final rest = _on ? _s.travel : 0.0;
    _x = AlwaysStoppedAnimation(rest);
    _ctrl.value = 1;
  }

  @override
  void didUpdateWidget(AppToggleDefault old) {
    super.didUpdateWidget(old);
    if (old.state != widget.state || old.size != widget.size) _animate();
  }

  /// 지금 자리에서 이어서 간다(연달아 누를 때 끊기지 않게). 켤 때 오른쪽이 +, 끌 때 왼쪽이 +
  void _animate() {
    final from = _x.value;
    final target = _on ? _s.travel : 0.0;
    final dir = _on ? 1.0 : -1.0;
    const over = AppMotion.switchOvershoot;
    _x = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: from,
          end: target + over * dir,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: AppMotion.switchOverMs.toDouble(),
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: target + over * dir,
          end: target - over * dir,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: AppMotion.switchBackMs.toDouble(),
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: target - over * dir,
          end: target,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: AppMotion.switchRestMs.toDouble(),
      ),
    ]).animate(_ctrl);
    _ctrl.forward(from: 0);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = _s;
    const colorDuration = Duration(milliseconds: AppMotion.switchOverMs);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () =>
          widget.onChange?.call(_on ? AppToggleOnOff.off : AppToggleOnOff.on),
      child: AnimatedContainer(
        duration: colorDuration,
        curve: Curves.easeInOut,
        width: s.track,
        height: s.knob + 4,
        padding: const EdgeInsets.all(AppSpacing.paddingContents4xs),
        decoration: BoxDecoration(
          color: _on ? AppColors.actionPrimary : AppColors.actionSecondary,
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (context, child) =>
              Transform.translate(offset: Offset(_x.value, 0), child: child),
          child: Align(
            alignment: Alignment.centerLeft,
            child: AnimatedContainer(
              duration: colorDuration,
              curve: Curves.easeInOut,
              width: s.knob,
              height: s.knob,
              decoration: BoxDecoration(
                color: AppColors.actionTertiary,
                shape: BoxShape.circle,
                boxShadow: _on ? AppShadow.knobOn : AppShadow.knobOff,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// AppToggleText — state(on|off) · btnText
//   h60 · 좌우 padding/contents/3xl 24 · 위아래 16 · radius/md 8 · 가로 HUG. 글자 bold/h4 16/24.
//   off action/secondary + contents/tertiary · on action/tertiary + 테두리 border/brand 1(안쪽) + contents/brand
// ─────────────────────────────────────────────
class AppToggleText extends StatelessWidget {
  const AppToggleText({
    super.key,
    this.state = AppToggleOnOff.off,
    this.btnText = 'Text',
    this.onChange,
  });

  final AppToggleOnOff state;
  final String btnText;
  final ValueChanged<AppToggleOnOff>? onChange;

  @override
  Widget build(BuildContext context) {
    final on = state == AppToggleOnOff.on;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChange?.call(on ? AppToggleOnOff.off : AppToggleOnOff.on),
      child: AnimatedContainer(
        duration: _kColorDuration,
        curve: Curves.easeOut,
        height: 60,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingContents3xl,
          vertical: AppSpacing.paddingContentsXl,
        ),
        decoration: BoxDecoration(
          color: on ? AppColors.actionTertiary : AppColors.actionSecondary,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        // 테두리는 foregroundDecoration — 콘솔 inset shadow 처럼 자리를 차지하지 않는다
        // (decoration.border 는 padding 에 더해져 HUG 폭이 +2 됐음)
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: on ? AppColors.actionPrimary : Colors.transparent,
            width: AppStroke.default_,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
        ),
        // HUG — Container 에 alignment 를 주면 폭이 팽창하므로 Center(widthFactor) 로 가운데 맞춤
        child: Center(
          widthFactor: 1,
          child: AnimatedDefaultTextStyle(
            duration: _kColorDuration,
            curve: Curves.easeOut,
            style: AppTypography.boldH4.copyWith(
              color: on ? AppColors.actionPrimary : AppColors.contentsTertiary,
            ),
            child: Text(btnText, maxLines: 1, softWrap: false),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// AppToggleContents — type(textSquare|textRound|iconRound) · state(left|right) · textL · textR
//   toggleTextSquare — 145×48 · action/secondary · radius/md 8. 고른 칸 action/tertiary + 테두리 border/brand 1(안쪽), 글자 bold/h4
//   toggleTextRound  — 120×36 · action/secondary · radius/full · 안쪽 2. 고른 pill action/primary, 글자 mid/h7 14
//   toggleIconRound  — 64×32 · action/tertiary · 테두리 stroke/thin 0.5 border/primary · radius/full. 고른 반쪽 action/primary
//   고른 칸이 motion-spring 으로 미끄러지고 글자색은 200ms. 표시는 칸을 꽉 채우므로 끝을 넘어가지 않고,
//   넘어갈 만큼 폭이 눌렸다가 제 폭으로 돌아온다(쫀득)
// ─────────────────────────────────────────────
enum AppToggleContentsType { textSquare, textRound, iconRound }

enum AppToggleSide { left, right }

class AppToggleContents extends StatefulWidget {
  const AppToggleContents({
    super.key,
    this.type = AppToggleContentsType.textSquare,
    this.state = AppToggleSide.left,
    this.textL = 'Text',
    this.textR = 'Text',
    this.fill = false,
    this.onChange,
  });

  final AppToggleContentsType type;
  final AppToggleSide state;
  final String textL;
  final String textR;

  /// 폭을 채운다 — textSquare · textRound (개발 추가).
  /// 라이브러리는 145 · 120 고정인데, 통합앱 예약 화면은 textSquare 를 섹션 폭 가득 쓴다
  final bool fill;
  final ValueChanged<AppToggleSide>? onChange;

  @override
  State<AppToggleContents> createState() => _AppToggleContentsState();
}

class _AppToggleContentsState extends State<AppToggleContents>
    with SingleTickerProviderStateMixin {
  /// 고른 칸 표시 — 0(왼쪽) ~ 1(오른쪽). 스프링이 1 을 넘어가는 만큼은 자리 대신 폭을 줄인다
  late final AnimationController _p = AnimationController.unbounded(
    vsync: this,
    value: widget.state == AppToggleSide.right ? 1 : 0,
  );

  static const _spring = SpringDescription(
    mass: AppMotion.springMass,
    stiffness: AppMotion.springStiffness,
    damping: AppMotion.springDamping,
  );

  @override
  void didUpdateWidget(AppToggleContents old) {
    super.didUpdateWidget(old);
    if (old.state != widget.state) {
      final target = widget.state == AppToggleSide.right ? 1.0 : 0.0;
      _p.animateWith(SpringSimulation(_spring, _p.value, target, _p.velocity));
    }
  }

  @override
  void dispose() {
    _p.dispose();
    super.dispose();
  }

  Widget _tap(AppToggleSide side, Widget child) => Expanded(
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => widget.onChange?.call(side),
      child: child,
    ),
  );

  @override
  Widget build(BuildContext context) {
    if (widget.type == AppToggleContentsType.iconRound) {
      // 고른 반쪽만 action/primary 에 바깥쪽 모서리가 둥글다. 아이콘 12 는 가운데에서 바깥쪽으로 2 치우친 자리,
      // 색은 고른 칸 contents/white · 나머지 contents/brand. 테두리는 고른 칸 위에(안쪽 선이 자리를 차지하지 않게)
      Widget half(AppToggleSide side) {
        final selected = widget.state == side;
        final left = side == AppToggleSide.left;
        final fg = selected ? AppColors.contentsWhite : AppColors.actionPrimary;
        return _tap(
          side,
          AnimatedContainer(
            duration: _kColorDuration,
            curve: Curves.easeOut,
            padding: EdgeInsets.only(left: left ? 4 : 0, right: left ? 0 : 4),
            decoration: BoxDecoration(
              color: selected ? AppColors.actionPrimary : Colors.transparent,
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(left ? AppRadius.full : 0),
                right: Radius.circular(left ? 0 : AppRadius.full),
              ),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              left
                  ? 'assets/app/toggle/mapviewMapNor.svg'
                  : 'assets/app/toggle/mapviewListNor.svg',
              width: 12,
              height: 12,
              colorFilter: ColorFilter.mode(fg, BlendMode.srcIn),
            ),
          ),
        );
      }

      return SizedBox(
        width: 64,
        height: 32,
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.full),
              child: Container(
                color: AppColors.actionTertiary,
                child: Row(
                  children: [
                    half(AppToggleSide.left),
                    half(AppToggleSide.right),
                  ],
                ),
              ),
            ),
            IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.full),
                  border: Border.all(
                    color: AppColors.borderPrimary,
                    width: AppStroke.thin,
                    strokeAlign: BorderSide.strokeAlignInside,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final isRound = widget.type == AppToggleContentsType.textRound;
    final pad = isRound ? AppSpacing.paddingContents4xs : 0.0;
    final radius = isRound ? AppRadius.full : AppRadius.md;

    Widget label(AppToggleSide side, String text) {
      final selected = widget.state == side;
      final style = isRound
          ? AppTypography.mediumH7L14.copyWith(
              color: selected
                  ? AppColors.contentsWhite
                  : AppColors.contentsTertiary,
            )
          : AppTypography.boldH4.copyWith(
              color: selected
                  ? AppColors.actionPrimary
                  : AppColors.contentsTertiary,
            );
      return _tap(
        side,
        Center(
          child: AnimatedDefaultTextStyle(
            duration: _kColorDuration,
            curve: Curves.easeOut,
            style: style,
            child: Text(text, maxLines: 1, softWrap: false),
          ),
        ),
      );
    }

    return Container(
      width: widget.fill ? double.infinity : (isRound ? 120 : 145),
      height: isRound ? 36 : 48,
      padding: EdgeInsets.all(pad),
      decoration: BoxDecoration(
        color: AppColors.actionSecondary,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: LayoutBuilder(
        builder: (context, c) {
          final half = c.maxWidth / 2;
          return Stack(
            children: [
              AnimatedBuilder(
                animation: _p,
                builder: (context, child) {
                  final v = _p.value;
                  // 자리는 칸 안으로만(0~1), 넘어간 만큼 폭을 줄인다. 눌리는 기준은 닿은 쪽 끝
                  final x = v.clamp(0.0, 1.0) * half;
                  final over = v > 1 ? v - 1 : (v < 0 ? -v : 0.0);
                  final scale = 1 - over;
                  return Positioned(
                    left: x,
                    top: 0,
                    bottom: 0,
                    width: half,
                    child: Transform(
                      transform: Matrix4.diagonal3Values(scale, 1, 1),
                      alignment: v > 0.5
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: child,
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isRound
                        ? AppColors.actionPrimary
                        : AppColors.actionTertiary,
                    borderRadius: BorderRadius.circular(radius),
                    border: isRound
                        ? null
                        : Border.all(
                            color: AppColors.actionPrimary,
                            width: AppStroke.default_,
                            strokeAlign: BorderSide.strokeAlignInside,
                          ),
                  ),
                ),
              ),
              Row(
                children: [
                  label(AppToggleSide.left, widget.textL),
                  label(AppToggleSide.right, widget.textR),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
// AppToggleCheck — size(default|lg) · check(check|radio) · state(sel|nor) · mainText · hasSub · subText
//   toggleCheckSquare — 세로 쌓기 · 가로 HUG · 왼쪽 정렬 · 배경 없음 · radius 8.
//   안쪽 위아래 16 · 좌우 padding/global 18, 줄 간격 gap/contents/xl 10. 최소 높이 default 54 · lg 64
//   테두리 1(안쪽) sel border/brand · nor border/tertiary.
//   main 줄 — 아이콘 24(체크 · 라디오) + 간격 10 + mainText bold/h4 (default contents/primary · lg contents/secondary).
//   subtext 줄(hasSub) — 왼쪽 34 를 띄워 mainText 아래에 맞춘 reg/h8 14/20 contents/secondary
// ─────────────────────────────────────────────
enum AppToggleCheckSize { default_, lg }

enum AppToggleCheckKind { check, radio }

enum AppToggleCheckState { sel, nor }

class AppToggleCheck extends StatelessWidget {
  const AppToggleCheck({
    super.key,
    this.size = AppToggleCheckSize.default_,
    this.check = AppToggleCheckKind.check,
    this.state = AppToggleCheckState.sel,
    this.mainText = 'Text',
    this.hasSub = false,
    this.subText = 'Text',
    this.onTap,
  });

  final AppToggleCheckSize size;
  final AppToggleCheckKind check;
  final AppToggleCheckState state;
  final String mainText;
  final bool hasSub;
  final String subText;

  /// 누를 때 (개발 추가)
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final sel = state == AppToggleCheckState.sel;
    final iconState = sel ? AppCheckState.on : AppCheckState.off;
    final lg = size == AppToggleCheckSize.lg;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: _kColorDuration,
        curve: Curves.easeOut,
        constraints: BoxConstraints(minHeight: lg ? 64 : 54),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingGlobal,
          vertical: AppSpacing.paddingContentsXl,
        ),
        // 테두리는 foregroundDecoration — 자리를 차지하지 않아 높이 56/86 이 콘솔과 같다
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: sel ? AppColors.actionPrimary : AppColors.borderTertiary,
            width: AppStroke.default_,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                check == AppToggleCheckKind.check
                    ? AppCheckboxIcon(state: iconState)
                    : AppRadioIcon(state: iconState),
                const SizedBox(width: AppSpacing.gapContentsXl),
                Text(
                  mainText,
                  maxLines: 1,
                  softWrap: false,
                  style: AppTypography.boldH4.copyWith(
                    color: lg
                        ? AppColors.contentsSecondary
                        : AppColors.contentsPrimary,
                  ),
                ),
              ],
            ),
            if (hasSub) ...[
              const SizedBox(height: AppSpacing.gapContentsXl),
              Padding(
                padding: const EdgeInsets.only(left: 34),
                child: Text(
                  subText,
                  maxLines: 1,
                  softWrap: false,
                  style: AppTypography.regularH8.copyWith(
                    color: AppColors.contentsSecondary,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
