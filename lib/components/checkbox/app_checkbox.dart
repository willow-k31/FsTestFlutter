import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 체크박스 — Figma Checkbox (35:4736). 라디오는 radio/app_radio.dart.
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
/// FS Switch → Check(toggleCheckSquare) · Row 체크 행도 이 아이콘을 쓴다.

/// Figma State — checkbox 는 on | off, radio 는 On | Off(코드는 소문자)
enum AppCheckState { on, off }

/// checkbox 아이콘 24 — 원 22 · on action/primary · off border/primary, 흰 체크 굵기 3.
/// 색 전환 200ms ease-out (콘솔 transition-colors 와 동일)
class AppCheckboxIcon extends StatelessWidget {
  const AppCheckboxIcon({super.key, this.state = AppCheckState.off});

  final AppCheckState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: AppMotion.colorMs),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeOut,
      child: SvgPicture.asset(
        state == AppCheckState.on
            ? 'assets/app/toggle/checkboxOn.svg'
            : 'assets/app/toggle/checkboxOff.svg',
        key: ValueKey(state),
        width: 24,
        height: 24,
      ),
    );
  }
}

/// checkbox — 누르면 on ↔ off
class AppCheckbox extends StatelessWidget {
  const AppCheckbox({super.key, this.state = AppCheckState.off, this.onChange});

  final AppCheckState state;

  /// 누를 때 다음 상태 (개발 추가)
  final ValueChanged<AppCheckState>? onChange;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChange?.call(
        state == AppCheckState.on ? AppCheckState.off : AppCheckState.on,
      ),
      child: SizedBox(
        width: 24,
        height: 24,
        child: AppCheckboxIcon(state: state),
      ),
    );
  }
}
