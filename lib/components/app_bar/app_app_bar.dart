import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 앱바 — Figma `App Bar (35:6023)`.
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
///
///   default  = appbar          — state(left|center) × theme 4종
///   home     = appbar/home     — 어두운 바 + BI + 쿠폰·메뉴
///   calendar = appbar/calendar — 가운데 "월 ▾ + 타이틀"
///   search   = appbar/search   — 입력창 48 · 0.5 테두리
enum AppAppBarType { default_, home, calendar, search }

enum AppAppBarState { left, center }

enum AppAppBarTheme {
  default_,
  transparentLight,
  transparentDark,
  transparentBlur,
}

class AppAppBar extends StatelessWidget {
  const AppAppBar({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.type = AppAppBarType.default_,
    this.state = AppAppBarState.left,
    this.theme = AppAppBarTheme.default_,
    this.hasIconLeft = true,
    this.hasTitle = true,
    this.titleText,
    this.hasIconRight1st = true,
    this.hasIconRight2nd = true,
    this.hasBtnText = false,
    this.btnText = '완료',
    this.hasCoupon = true,
    this.monthText = '12월',
    this.placeholderText = 'Placeholder text',
    // ── 개발 추가 ──
    this.onIconLeft,
    this.onIconRight1st,
    this.onIconRight2nd,
    this.onBtnText,
    this.onCoupon,
    this.onMenu,
    this.onMonthTap,
    this.onValueChange,
  });

  final AppAppBarType type;
  final AppAppBarState state;
  final AppAppBarTheme theme;
  final bool hasIconLeft;
  final bool hasTitle;

  /// 기본값은 타입별로 다르다 (default "Title text" / calendar "예약 내역")
  final String? titleText;
  final bool hasIconRight1st;
  final bool hasIconRight2nd;
  final bool hasBtnText;
  final String btnText;
  final bool hasCoupon;
  final String monthText;
  final String placeholderText;

  final VoidCallback? onIconLeft;
  final VoidCallback? onIconRight1st;
  final VoidCallback? onIconRight2nd;
  final VoidCallback? onBtnText;
  final VoidCallback? onCoupon;
  final VoidCallback? onMenu;
  final VoidCallback? onMonthTap;
  final ValueChanged<String>? onValueChange;

  String get _title =>
      titleText ?? (type == AppAppBarType.calendar ? '예약 내역' : 'Title text');

  Color get _fg => theme == AppAppBarTheme.transparentDark
      ? AppColors.contentsWhite
      : AppColors.contentsPrimary;

  Widget _svg(String asset, Color color, {double size = 24}) => SizedBox(
    width: size,
    height: size,
    child: SvgPicture.asset(
      asset,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    ),
  );

  Widget _iconButton(Widget child, VoidCallback? onTap) => GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    switch (type) {
      // home — 어두운 바(하단 radius 16) + BI 156×16 + 쿠폰·메뉴 (gap 14)
      case AppAppBarType.home:
        return Container(
          padding: const EdgeInsets.fromLTRB(18, 4, 18, 18),
          decoration: const BoxDecoration(
            color: AppColors.contentsPrimary,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
          ),
          child: Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 16,
                  // 콘솔: 156×16 상자 안 로고 (2.66, 0.8)
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 2.66),
                      child: SvgPicture.asset(
                        'assets/app/appbar/homeBi.svg',
                        height: 14,
                      ),
                    ),
                  ),
                ),
              ),
              if (hasCoupon) ...[
                _iconButton(
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: SvgPicture.asset('assets/app/appbar/homeCoupon.svg'),
                  ),
                  onCoupon,
                ),
                const SizedBox(width: 14),
              ],
              _iconButton(
                SizedBox(
                  width: 24,
                  height: 24,
                  child: SvgPicture.asset('assets/app/appbar/homeMenu.svg'),
                ),
                onMenu,
              ),
            ],
          ),
        );

      // calendar — 가운데 "월 ▾" + 타이틀 (gap 10)
      case AppAppBarType.calendar:
        return Container(
          constraints: const BoxConstraints(minHeight: 60),
          padding: const EdgeInsets.all(AppSpacing.paddingGlobal),
          color: AppColors.surfacePrimary,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (hasIconLeft)
                Align(
                  alignment: Alignment.centerLeft,
                  child: _iconButton(
                    _svg(
                      'assets/app/appbar/appbarArrowBack.svg',
                      AppColors.contentsPrimary,
                    ),
                    onIconLeft,
                  ),
                ),
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: onMonthTap,
                    behavior: HitTestBehavior.opaque,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          monthText,
                          style: AppTypography.boldH4.copyWith(
                            color: AppColors.contentsPrimary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        // 콘솔 items-center — Row 가 이미 세로 중앙이라 top 6 을 더 주면 이중 적용
                        _svg(
                          'assets/app/icons/sortBlackMore.svg',
                          AppColors.contentsSecondary,
                          size: 12,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gapContentsXl),
                  Text(
                    _title,
                    style: AppTypography.boldH4.copyWith(
                      color: AppColors.contentsPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );

      // search — 60h 안에 입력창 48 · 0.5 테두리 · radius 8
      case AppAppBarType.search:
        return Container(
          height: 60,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.paddingGlobal,
          ),
          color: AppColors.surfacePrimary,
          alignment: Alignment.center,
          child: Container(
            height: 48,
            padding: const EdgeInsets.only(left: 6, right: 16),
            decoration: BoxDecoration(
              color: AppColors.surfacePrimary,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.borderPrimary, width: 0.5),
            ),
            child: Row(
              children: [
                if (hasIconLeft) ...[
                  _iconButton(
                    _svg(
                      'assets/app/appbar/appbarArrowBack.svg',
                      AppColors.contentsTertiary,
                    ),
                    onIconLeft,
                  ),
                  const SizedBox(width: AppSpacing.gapContentsXl),
                ],
                Expanded(
                  child: TextField(
                    onChanged: onValueChange,
                    style: AppTypography.boldH4.copyWith(
                      color: AppColors.contentsPrimary,
                    ),
                    decoration: InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                      hintText: placeholderText,
                      hintStyle: AppTypography.boldH4.copyWith(
                        color: AppColors.contentsTertiary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );

      // default — 60h · pad 18 · left(gap 8) | center(절대 중앙) · 우측 gap 20
      case AppAppBarType.default_:
        final fg = _fg;
        final bar = Container(
          height: 60,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.paddingGlobal,
          ),
          color: switch (theme) {
            AppAppBarTheme.default_ => AppColors.surfacePrimary,
            AppAppBarTheme.transparentBlur =>
              AppColors.surfacePrimary.withValues(alpha: 0.6),
            _ => Colors.transparent,
          },
          // 60h 안에서 행·타이틀 모두 세로 중앙 (Stack 기본 topStart 방지)
          child: Stack(
            alignment: Alignment.center,
            children: [
              Row(
                children: [
                  if (hasIconLeft)
                    _iconButton(
                      _svg('assets/app/appbar/appbarArrowBack.svg', fg),
                      onIconLeft,
                    ),
                  // 콘솔 flex gap-contents-lg(8) — 자식 사이에만 들어간다
                  if (state == AppAppBarState.left && hasTitle) ...[
                    if (hasIconLeft)
                      const SizedBox(width: AppSpacing.gapContentsLg),
                    Expanded(
                      child: Text(
                        _title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.boldH4.copyWith(color: fg),
                      ),
                    ),
                    if (hasIconRight1st || hasIconRight2nd || hasBtnText)
                      const SizedBox(width: AppSpacing.gapContentsLg),
                  ] else
                    const Spacer(),
                  // right action — gap 20
                  if (hasIconRight1st) ...[
                    _iconButton(
                      _svg('assets/app/appbar/appbarSetting.svg', fg),
                      onIconRight1st,
                    ),
                  ],
                  if (hasIconRight2nd) ...[
                    if (hasIconRight1st) const SizedBox(width: 20),
                    _iconButton(
                      _svg('assets/app/appbar/appbarClose.svg', fg),
                      onIconRight2nd,
                    ),
                  ],
                  if (hasBtnText) ...[
                    if (hasIconRight1st || hasIconRight2nd)
                      const SizedBox(width: 20),
                    GestureDetector(
                      onTap: onBtnText,
                      behavior: HitTestBehavior.opaque,
                      child: Text(
                        btnText,
                        style: AppTypography.mediumH7L20.copyWith(color: fg),
                      ),
                    ),
                  ],
                ],
              ),
              if (state == AppAppBarState.center && hasTitle)
                // 콘솔 px-[86px] — 바 좌우 패딩 18 안이므로 68 을 더 비워 아이콘과 겹치지 않게 말줄임
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 86 - 18),
                  child: Center(
                    child: Text(
                      _title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.boldH4.copyWith(color: fg),
                    ),
                  ),
                ),
            ],
          ),
        );
        if (theme == AppAppBarTheme.transparentBlur) {
          return ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: bar,
            ),
          );
        }
        return bar;
    }
  }
}
