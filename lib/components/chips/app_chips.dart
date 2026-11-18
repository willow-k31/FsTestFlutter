import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 칩스 — Figma `Badge (2164:5937)` · `Fillter (2164:5994)`.
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.

// ─────────────────────────────────────────────
// AppBadge
//   size(default|lg|xlg) · type(text|onlyIcon|withIcon|multiText) · color(11종)
//   text · hasTextBold/RegGreen/RegGrey · boldText/greenText/greyText · hasIcon
// ─────────────────────────────────────────────
enum AppBadgeSize { default_, lg, xlg }

enum AppBadgeType { text, onlyIcon, withIcon, multiText }

enum AppBadgeColor {
  grey900,
  grey700,
  grey500,
  grey300,
  grey50,
  brand,
  s5,
  kkoYellow,
  kkoBrown,
  green,
  blue,
}

class AppBadge extends StatelessWidget {
  const AppBadge({
    super.key,
    this.size = AppBadgeSize.default_,
    this.type = AppBadgeType.text,
    this.color = AppBadgeColor.grey900,
    this.text = 'Text',
    this.hasTextBold = true,
    this.hasRegGreen = true,
    this.hasRegGrey = true,
    this.boldText,
    this.greenText,
    this.greyText,
    this.hasIcon = true,
    this.icon,
  });

  final AppBadgeSize size;
  final AppBadgeType type;
  final AppBadgeColor color;
  final String text;
  final bool hasTextBold;
  final bool hasRegGreen;
  final bool hasRegGrey;
  final String? boldText;
  final String? greenText;
  final String? greyText;
  final bool hasIcon;

  /// 개발 추가 — 아이콘 슬롯(instance swap). 비우면 16, cashierless
  final Widget? icon;

  static const _colorMap = {
    AppBadgeColor.grey900: (AppColors.badgePrimary, AppColors.contentsWhite),
    AppBadgeColor.grey700: (AppColors.badgeQ, AppColors.contentsWhite),
    AppBadgeColor.grey500: (AppColors.badgeSecondary, AppColors.contentsWhite),
    AppBadgeColor.grey300: (AppColors.badgeTertiary, AppColors.contentsWhite),
    AppBadgeColor.grey50: (AppColors.badgeMuted, AppColors.contentsSecondary),
    AppBadgeColor.brand: (AppColors.badgeBrand, AppColors.contentsWhite),
    AppBadgeColor.s5: (AppColors.badgeT1, AppColors.contentsWhite),
    AppBadgeColor.kkoYellow: (AppColors.badgeKakaoY, AppColors.contentsPrimary),
    AppBadgeColor.kkoBrown: (AppColors.badgeKakaoB, AppColors.badgeKakaoY),
    AppBadgeColor.green: (AppColors.badgeG, AppColors.contentsWhite),
    AppBadgeColor.blue: (AppColors.badgeR, AppColors.contentsWhite),
  };

  Widget get _iconNode =>
      icon ?? SvgPicture.asset('assets/app/icons/cashierlessColored.svg');

  @override
  Widget build(BuildContext context) {
    switch (type) {
      // onlyIcon — 18×18 · radius/sm 4 · 아이콘 16 · badge/muted
      case AppBadgeType.onlyIcon:
        return Container(
          width: 18,
          height: 18,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.badgeMuted,
            borderRadius: BorderRadius.circular(4),
          ),
          child: SizedBox(width: 16, height: 16, child: _iconNode),
        );

      // withIcon — radius/full · 좌우 6 위아래 4 · 아이콘 12 + gap 2
      case AppBadgeType.withIcon:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          decoration: const BoxDecoration(
            color: AppColors.badgeMuted,
            borderRadius: BorderRadius.all(Radius.circular(999)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasIcon) ...[
                SizedBox(width: 12, height: 12, child: _iconNode),
                const SizedBox(width: 2),
              ],
              Text(
                text,
                style: AppTypography.boldC2L13.copyWith(
                  color: AppColors.contentsSecondary,
                ),
              ),
            ],
          ),
        );

      // multiText — 굵은 회색 + 초록 + 회색 세 조각, 간격 없이
      case AppBadgeType.multiText:
        final box = size == AppBadgeSize.default_
            ? const EdgeInsets.symmetric(horizontal: 4, vertical: 2)
            : const EdgeInsets.all(4);
        return Container(
          constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
          padding: box,
          decoration: BoxDecoration(
            color: AppColors.badgeMuted,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasTextBold)
                Text(
                  boldText ?? text,
                  style: AppTypography.boldC2L13.copyWith(
                    color: AppColors.contentsSecondary,
                  ),
                ),
              if (hasRegGreen)
                Text(
                  greenText ?? text,
                  style: AppTypography.regularC3L13.copyWith(
                    color: AppColors.actionPrimary,
                  ),
                ),
              if (hasRegGrey)
                Text(
                  greyText ?? text,
                  style: AppTypography.regularC3L13.copyWith(
                    color: AppColors.contentsSecondary,
                  ),
                ),
            ],
          ),
        );

      // text — 배경 badge/*, 최소 크기 안 가운데
      case AppBadgeType.text:
        final (bg, fg) = _colorMap[color]!;
        final pad = switch (size) {
          AppBadgeSize.default_ => const EdgeInsets.symmetric(
            horizontal: 4,
            vertical: 2,
          ),
          AppBadgeSize.lg => const EdgeInsets.all(4),
          AppBadgeSize.xlg => const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 4,
          ),
        };
        // HUG — Center(widthFactor/heightFactor 1)로 내용 크기만 차지, 최소 18×18 안 가운데
        return Container(
          constraints: BoxConstraints(
            minWidth: size == AppBadgeSize.lg ? 21 : 18,
            minHeight: 18,
          ),
          padding: pad,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Text(
              text,
              style:
                  (size == AppBadgeSize.xlg
                          ? AppTypography.mediumC1
                          : AppTypography.boldC2L13)
                      .copyWith(color: fg),
            ),
          ),
        );
    }
  }
}

// ─────────────────────────────────────────────
// AppFilter — Figma Fillter. h38 · HUG · stroke/thin 0.5, nor|sel
//   chipsTextA(이름) · chipsTextB(개수) · chipsTextC(앞 reg) · venueSymbol 4종
// ─────────────────────────────────────────────
enum AppFilterState { nor, sel }

enum AppVenueSymbolType { quantum, screen, academy, gswing }

class AppFilter extends StatelessWidget {
  const AppFilter({
    super.key,
    this.state = AppFilterState.nor,
    this.chipsTextA = '전체',
    this.chipsTextB = '12',
    this.hasChipsTextB = true,
    this.chipsTextC = '',
    this.hasChipsTextC = false,
    this.hasSymbol = true,
    this.symbol = AppVenueSymbolType.quantum,
    this.icon,
    this.onTap,
  });

  final AppFilterState state;
  final String chipsTextA;
  final String chipsTextB;
  final bool hasChipsTextB;
  final String chipsTextC;
  final bool hasChipsTextC;
  final bool hasSymbol;
  final AppVenueSymbolType symbol;

  /// 개발 추가 — 심볼 대신 아이콘 슬롯
  final Widget? icon;
  final VoidCallback? onTap;

  static const _symbolAsset = {
    AppVenueSymbolType.quantum: 'assets/app/venue/venueSymbolQuantumNor.svg',
    AppVenueSymbolType.screen: 'assets/app/venue/venueSymbolScreenNor.svg',
    AppVenueSymbolType.academy: 'assets/app/venue/venueSymbolAcademyNor.svg',
    AppVenueSymbolType.gswing: 'assets/app/venue/venueSymbolGswingNor.svg',
  };

  @override
  Widget build(BuildContext context) {
    final sel = state == AppFilterState.sel;
    final fg = sel ? AppColors.actionPrimary : AppColors.contentsSecondary;
    // 이름 nor mid/h7 14/18 · sel bold/h6 14/20, 개수 nor mid/c1 12/18 · sel bold/c0 12/15 (콘솔 AppFilter 동일)
    final base = sel ? AppTypography.boldH6 : AppTypography.mediumH7L18;
    final count = sel
        ? AppTypography.boldC0L12.copyWith(height: 15 / 12)
        : AppTypography.mediumC1;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 38,
        // 좌우 padding/contents/md 12 — stroke/thin 0.5 가 안쪽을 먹으므로 11.5
        padding: const EdgeInsets.symmetric(horizontal: 11.5),
        decoration: BoxDecoration(
          color: AppColors.surfacePrimary,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: sel ? AppColors.actionPrimary : AppColors.borderPrimary,
            width: AppStroke.thin,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasSymbol) ...[
              SizedBox(
                width: 12,
                height: 12,
                child:
                    icon ??
                    SvgPicture.asset(
                      _symbolAsset[symbol]!,
                      colorFilter: ColorFilter.mode(fg, BlendMode.srcIn),
                    ),
              ),
              const SizedBox(width: 4),
            ],
            if (hasChipsTextC) ...[
              Text(
                chipsTextC,
                style: AppTypography.regularH8.copyWith(color: fg),
              ),
              const SizedBox(width: 4),
            ],
            Text(chipsTextA, style: base.copyWith(color: fg)),
            // 이름 + 개수 — gap 1
            if (hasChipsTextB) ...[
              const SizedBox(width: 1),
              Text(chipsTextB, style: count.copyWith(color: fg)),
            ],
          ],
        ),
      ),
    );
  }
}
