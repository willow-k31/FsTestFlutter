import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../checkbox/app_checkbox.dart' show AppCheckState;

/// FS 라디오 — Figma Radio Button (2218:7103). 상태 타입(AppCheckState)은 체크박스와 같다.
/// FS Switch → Radio · Row 라디오 행도 이 아이콘을 쓴다.

/// radio 아이콘 24 — On 초록 원 22 + 흰 점 8 · Off 흰 원 + 테두리 border/primary + 회색 점 8
class AppRadioIcon extends StatelessWidget {
  const AppRadioIcon({super.key, this.state = AppCheckState.off});

  final AppCheckState state;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      state == AppCheckState.on
          ? 'assets/app/toggle/radioOn.svg'
          : 'assets/app/toggle/radioOff.svg',
      width: 24,
      height: 24,
    );
  }
}

/// radio — 누르면 켜진다(끄기는 같은 묶음의 다른 라디오를 고를 때)
class AppRadio extends StatelessWidget {
  const AppRadio({super.key, this.state = AppCheckState.off, this.onSelect});

  final AppCheckState state;

  /// 누를 때 — 라디오는 켜기만 한다 (개발 추가)
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onSelect,
      child: SizedBox(width: 24, height: 24, child: AppRadioIcon(state: state)),
    );
  }
}
