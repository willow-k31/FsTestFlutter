import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 행 아이템 — Figma Row 페이지 › Common 의 아이콘(그림) + 글 형태 (Row › Item).
///
/// - icon — 아이콘 24 → 10 → 글 한 줄(보통 추가 행) · 높이 48
/// - item — 아이콘 42 → 16 → 글 (위 · 아래)
/// - empty — emptyBubble · emptyIP: 그림 → 20 → 안내 글 · 아래 28
///
/// 에셋: assets/app/row/ · assets/app/venue/venueOptionlefthandLg.svg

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

// ── W. Icon ──

/// common/icon — 높이 48 · add 24 → 10 → regular/h5. 보통 "추가" 행
class AppRowIcon extends StatelessWidget {
  const AppRowIcon({super.key, this.text = 'Text area', this.icon, this.onTap});

  final String text;
  final Widget? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => _tap(
    SizedBox(
      height: 48,
      child: Row(
        children: [
          icon ?? SvgPicture.asset('$_dir/add.svg', width: 24, height: 24),
          const SizedBox(width: AppSpacing.gapContentsXl),
          Text(text, style: _h5.copyWith(color: AppColors.contentsPrimary)),
        ],
      ),
    ),
    onTap,
    label: text,
  );
}

/// common/item — 아이콘 42(시안 venueOption lefthand) → 16 → medium/h7 contents/primary 가운데
class AppRowItem extends StatelessWidget {
  const AppRowItem({super.key, this.itemText = 'Text', this.icon});

  final String itemText;
  final Widget? icon;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      icon ??
          SvgPicture.asset(
            'assets/app/venue/venueOptionlefthandLg.svg',
            width: 42,
            height: 42,
          ),
      const SizedBox(height: AppSpacing.gapContents3xl),
      Text(
        itemText,
        textAlign: TextAlign.center,
        style: _h7.copyWith(color: AppColors.contentsPrimary),
      ),
    ],
  );
}

// ── Empty ──

/// Figma emptyBubble(말풍선 100) | emptyIP(캐릭터 110)
enum AppRowEmptyType { bubble, ip }

/// common/empty — 그림 → 20 → regular/h5 contents/secondary 가운데 · 아래 28
class AppRowEmpty extends StatelessWidget {
  const AppRowEmpty({
    super.key,
    this.type = AppRowEmptyType.bubble,
    this.emptyText = 'Text text',
    this.icon,
  });

  final AppRowEmptyType type;
  final String emptyText;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final ip = type == AppRowEmptyType.ip;
    return Semantics(
      liveRegion: true,
      label: emptyText,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon ??
                SvgPicture.asset(
                  '$_dir/${ip ? 'emptyIp' : 'emptyBubble'}.svg',
                  width: ip ? 110 : 100,
                  height: ip ? 110 : 100,
                ),
            const SizedBox(height: AppSpacing.gapContainerSm),
            Text(
              emptyText,
              textAlign: TextAlign.center,
              style: _h5.copyWith(color: AppColors.contentsSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
