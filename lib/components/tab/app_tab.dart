import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 탭 — Figma `tab (2165:7681)` · `tabCombination (2165:7664)` · `sort (2165:7737)`.
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.

// ─────────────────────────────────────────────
// AppTab — mode(default|dark) · size(top 60|normal 48) · state(sel|nor|default) · tabText
//   밑줄: sel 2px(contents/primary) · nor 1px(border/primary) · default 없음
// ─────────────────────────────────────────────
enum AppTabMode { default_, dark }

/// 디자인 콘솔 size — top 60 · normal 48
enum AppTabSize { top, normal }

enum AppTabState { sel, nor, default_ }

class AppTab extends StatelessWidget {
  const AppTab({
    super.key,
    this.mode = AppTabMode.default_,
    this.size = AppTabSize.top,
    this.state = AppTabState.sel,
    this.tabText = 'text',
    this.onTap,
  });

  final AppTabMode mode;
  final AppTabSize size;
  final AppTabState state;
  final String tabText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = mode == AppTabMode.dark;
    final fg = dark ? AppColors.contentsWhite : AppColors.contentsPrimary;
    final underline = switch (state) {
      AppTabState.sel => BorderSide(
        color: dark ? AppColors.contentsWhite : AppColors.contentsPrimary,
        width: 2,
      ),
      AppTabState.nor => const BorderSide(
        color: AppColors.borderPrimary,
        width: 1,
      ),
      AppTabState.default_ => BorderSide.none,
    };

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: size == AppTabSize.top ? 60 : 48,
        constraints: const BoxConstraints(minWidth: 32),
        alignment: Alignment.center,
        // 밑줄은 foregroundDecoration — 콘솔 inset shadow 처럼 자리를 차지하지 않아
        // 글자가 60/48 정중앙에 놓이고 상태 전환 때 흔들리지 않는다
        foregroundDecoration: BoxDecoration(border: Border(bottom: underline)),
        child: Text(
          tabText,
          style:
              (state == AppTabState.sel
                      ? AppTypography.boldH4
                      : AppTypography.regularH5)
                  .copyWith(color: fg),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// AppTabCombination — type(top|normal|scrollable)
//   top·normal: 균등 분할 4탭 / scrollable: h48 · 좌우 20 · 탭 사이 30 · HUG
// ─────────────────────────────────────────────
enum AppTabCombinationType { top, normal, scrollable }

class AppTabCombination extends StatelessWidget {
  const AppTabCombination({
    super.key,
    this.type = AppTabCombinationType.top,
    this.tabs = const ['text', 'text', 'text', 'text'],
    this.selectedIndex = 0,
    this.mode = AppTabMode.default_,
    this.onChange,
  });

  final AppTabCombinationType type;
  final List<String> tabs;
  final int selectedIndex;
  final AppTabMode mode;
  final ValueChanged<int>? onChange;

  @override
  Widget build(BuildContext context) {
    if (type == AppTabCombinationType.scrollable) {
      // 아래 1px 선은 조합이 긋고(자리 차지 없음), 선택 탭 밑줄 2가 그 위에 겹친다.
      // 선을 Border 로 두면 48 안에서 1 을 먹어 탭이 47 로 눌리고 회색 선이 밑줄 아래로 비친다.
      return SizedBox(
        height: 48,
        child: Stack(
          children: [
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 1,
              child: ColoredBox(color: AppColors.borderPrimary),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  for (var i = 0; i < tabs.length; i++) ...[
                    if (i > 0) const SizedBox(width: 30),
                    AppTab(
                      mode: mode,
                      size: AppTabSize.normal,
                      state: i == selectedIndex
                          ? AppTabState.sel
                          : AppTabState.default_,
                      tabText: tabs[i],
                      onTap: () => onChange?.call(i),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
    }
    // top(h60) · normal(h48) — 균등 분할
    return Row(
      children: [
        for (var i = 0; i < tabs.length; i++)
          Expanded(
            child: AppTab(
              mode: mode,
              size: type == AppTabCombinationType.top
                  ? AppTabSize.top
                  : AppTabSize.normal,
              state: i == selectedIndex ? AppTabState.sel : AppTabState.nor,
              tabText: tabs[i],
              onTap: () => onChange?.call(i),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// AppSort — state(nor|sel|new) · size(default h32|lg h38)
//   textSort · hasIcon · hasArrow. radius full · 좌우 12 · gap 4 · 최소 폭 48
// ─────────────────────────────────────────────
enum AppSortState { nor, sel, new_ }

enum AppSortSize { default_, lg }

class AppSort extends StatelessWidget {
  const AppSort({
    super.key,
    this.state = AppSortState.nor,
    this.size = AppSortSize.default_,
    this.textSort = '거리순',
    this.hasIcon = true,
    this.icon,
    this.hasArrow = true,
    this.arrow,
    this.onTap,
  });

  final AppSortState state;
  final AppSortSize size;
  final String textSort;
  final bool hasIcon;
  final Widget? icon;
  final bool hasArrow;
  final Widget? arrow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final sel = state == AppSortState.sel;
    final fg = sel ? AppColors.contentsWhite : AppColors.contentsSecondary;
    final borderColor = switch (state) {
      AppSortState.nor => AppColors.borderPrimary,
      AppSortState.new_ => AppColors.borderTertiary,
      AppSortState.sel => null,
    };
    final bold = sel && size == AppSortSize.lg;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: size == AppSortSize.lg ? 38 : 32,
        constraints: const BoxConstraints(minWidth: 48),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: sel
              ? AppColors.actionSortSelected
              : AppColors.actionSortDefault,
          borderRadius: BorderRadius.circular(999),
        ),
        // 테두리 0.5 는 foregroundDecoration — 콘솔 inset shadow 처럼 HUG 폭에 더해지지 않는다
        foregroundDecoration: borderColor != null
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: borderColor, width: 0.5),
              )
            : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (hasIcon) ...[
              SizedBox(
                width: 16,
                height: 16,
                child:
                    icon ??
                    SvgPicture.asset('assets/app/icons/cashierlessColored.svg'),
              ),
              const SizedBox(width: 4),
            ],
            Text(
              textSort,
              style: (bold ? AppTypography.boldH6 : AppTypography.regularH8)
                  .copyWith(color: fg),
            ),
            if (hasArrow) ...[
              const SizedBox(width: 4),
              SizedBox(
                width: 12,
                height: 12,
                child:
                    arrow ??
                    SvgPicture.asset(
                      'assets/app/icons/sortBlackMore.svg',
                      colorFilter: ColorFilter.mode(fg, BlendMode.srcIn),
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
