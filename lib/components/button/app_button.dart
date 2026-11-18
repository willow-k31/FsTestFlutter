import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 버튼 — Figma `button (2163:4418)`.
///
/// **변수명은 디자인 콘솔(Figma 변형 속성)을 그대로 따른다.**
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
///
///   디자인 변수 : size(lg|md|sm) · type(solid|line|withIcon) ·
///                color(primary|grey|yellow|white) · state(enable|disable) ·
///                btnText · icon
///   개발 추가   : iconSlot · onTap
///
/// 실측 (Willow React 구현 기준):
///   solid·line — 좌우 24 · radius 8 · lg 54 · md 48 bold/h4 · sm 42 bold/h6
///   withIcon   — 좌우 12 · 아이콘 16 + gap 6 · mid/h7 14 · 흰 배경 + 0.5 테두리
///   disable    — primary 만 연초록(action/primary-disabled), 나머지는 grey 공통
///   눌림       — 리플(InkRipple)만. 색 · 크기는 바꾸지 않는다(디자인 결정 2026-11-11)
///                primary solid action/primary-press · yellow gray/900 10% · 그 외 action/secondary-press, 비활성은 리플 없음
/// 디자인 콘솔 size — lg 54 · md 48 · sm 42
enum AppButtonSize { lg, md, sm }

enum AppButtonType { solid, line, withIcon }

enum AppButtonColor { primary, grey, yellow, white }

enum AppButtonState { enable, disable }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.size = AppButtonSize.lg,
    this.type = AppButtonType.solid,
    this.color = AppButtonColor.primary,
    this.state = AppButtonState.enable,
    this.btnText = 'Text',
    this.icon = true,
    // ── 개발 추가 ──
    this.iconSlot,
    this.onTap,
  });

  final AppButtonSize size;
  final AppButtonType type;
  final AppButtonColor color;
  final AppButtonState state;
  final String btnText;

  /// 디자인 콘솔 `icon` — withIcon 전용 아이콘 표시
  final bool icon;

  /// 개발 추가 — 아이콘 슬롯. 비우면 16, calendar
  final Widget? iconSlot;
  final VoidCallback? onTap;

  double get _height => switch (size) {
    AppButtonSize.lg => 54,
    AppButtonSize.md => 48,
    AppButtonSize.sm => 42,
  };

  bool get _disabled => state == AppButtonState.disable;

  @override
  Widget build(BuildContext context) {
    final isWithIcon = type == AppButtonType.withIcon;

    // 색 결정 — disable 은 primary solid 만 연초록, 그 외 grey 공통
    Color bg;
    Color fg;
    Color? border;
    if (_disabled) {
      if (type == AppButtonType.solid && color == AppButtonColor.primary) {
        bg = AppColors.actionPrimaryDisabled;
        fg = AppColors.contentsWhite;
      } else {
        bg = AppColors.actionSecondary; // action/secondary
        fg = AppColors.contentsTertiary;
        border = null; // 테두리 색만 지워 크기 유지
      }
    } else {
      switch (type) {
        case AppButtonType.line:
          bg = Colors.transparent;
          fg = AppColors.contentsSecondary;
          border = AppColors.borderTertiary;
        case AppButtonType.withIcon:
          bg = AppColors.actionTertiary;
          fg = AppColors.contentsSecondary;
          border = AppColors.borderTertiary;
        case AppButtonType.solid:
          switch (color) {
            case AppButtonColor.primary:
              bg = AppColors.actionPrimary;
              fg = AppColors.contentsWhite;
            case AppButtonColor.grey:
              bg = AppColors.actionSecondary;
              fg = AppColors.contentsSecondary;
            case AppButtonColor.yellow:
              bg = AppColors.badgeKakaoY; // etc/kakao-y #FFDE11 — 웹 · 가이드와 같은 값
              fg = AppColors.contentsPrimary;
            case AppButtonColor.white:
              bg = AppColors.actionTertiary;
              fg = AppColors.contentsPrimary;
          }
      }
    }

    final textStyle = isWithIcon
        ? AppTypography.mediumH7L20.copyWith(color: fg, height: 1.0)
        : (size == AppButtonSize.sm
                  ? AppTypography.boldH6
                  : AppTypography.boldH4)
              .copyWith(color: fg);

    final solid = type == AppButtonType.solid;
    final rippleColor = solid && color == AppButtonColor.primary
        ? AppRipple.onBrand
        : solid && color == AppButtonColor.yellow
        ? AppRipple.onKakao
        : AppRipple.onLight;
    final radius = BorderRadius.circular(AppRadius.md);

    // 리플은 Ink 바탕 위 · 글자 아래에 그려진다. 앱 테마의 splashFactory 와 상관없이 InkRipple 로 고정
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: _disabled ? null : onTap,
        borderRadius: radius,
        splashFactory: InkRipple.splashFactory,
        splashColor: rippleColor,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        child: Ink(
          height: _height,
          // lg 는 콘솔 pt-padding-4xs(2) 로 글자가 1px 아래
          padding: EdgeInsets.only(
            left: isWithIcon ? 12 : 24,
            right: isWithIcon ? 12 : 24,
            top: size == AppButtonSize.lg ? 2 : 0,
          ),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: radius,
            border: (type != AppButtonType.solid && border != null)
                ? Border.all(color: border, width: 0.5)
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            // 허브 요청: 폭을 채울 때 글자가 왼쪽에 붙음 — 가운데 정렬 (이 패키지 사본만)
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isWithIcon && icon) ...[
                SizedBox(
                  width: 16,
                  height: 16,
                  // 16, calendar — 아이콘 색은 시안 원색(초록 #22BB5F + 흰 체크) 그대로, 글자색으로 칠하지 않는다.
                  // disable 은 투명도 40% 로만 가라앉힌다 (콘솔 AppButton 과 동일)
                  child: Opacity(
                    opacity: _disabled ? 0.4 : 1,
                    child:
                        iconSlot ??
                        SvgPicture.asset('assets/app/icons/calendar.svg'),
                  ),
                ),
                const SizedBox(width: AppSpacing.gapContentsMd),
              ],
              Text(btnText, style: textStyle),
            ],
          ),
        ),
      ),
    );
  }
}

/// 리플을 그리는 눌림 상자 — Ink 바탕 위 · 글자 아래(InkRipple, motion-ripple). 팝업 버튼 · 버튼 조합이 쓴다.
/// AppButton 과 같다 — 앱 테마와 상관없이 InkRipple, 눌림 색(highlight) · hover 색은 쓰지 않는다. onTap 이 없으면 리플도 없다
class AppRippleBox extends StatelessWidget {
  const AppRippleBox({
    super.key,
    required this.child,
    required this.splashColor,
    this.onTap,
    this.color,
    this.height,
    this.padding,
    this.radius = AppRadius.md,
  });

  final Widget child;

  /// AppRipple.onBrand · onLight · onKakao
  final Color splashColor;
  final VoidCallback? onTap;

  /// 바탕 — 없으면 투명(텍스트 버튼)
  final Color? color;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(radius);
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: r,
        splashFactory: InkRipple.splashFactory,
        splashColor: splashColor,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        child: Ink(
          height: height,
          padding: padding,
          decoration: BoxDecoration(color: color, borderRadius: r),
          child: Center(child: child),
        ),
      ),
    );
  }
}
