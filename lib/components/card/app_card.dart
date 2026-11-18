import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 카드 바탕 — Figma Row 페이지 카드(history 2203:13656 · course 2251:3433).
///
/// 바탕 surface/secondary · radius/md 8 · 좌우 18(padding/card/lg) · 위아래 16(padding/card/md).
/// 폭은 부모를 채운다(시안 324 — 화면 좌우 18 안쪽). 안쪽 배치는 [child] 가 정한다.
///
/// 부품 — 카드 안에 붙는 작은 상태 표시 (Figma Row › Common 의 Rating · State)
/// - Rating — courseDifficulty(ratingCourse · ratingGreen)
/// - State — lockerState · gameBadgeSet
/// 에셋: assets/app/row/
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.semanticLabel,
  });

  final Widget child;

  /// 누르면 카드 전체가 버튼
  final VoidCallback? onTap;

  /// 버튼일 때 읽을 이름
  final String? semanticLabel;

  static const padding = EdgeInsets.symmetric(
    horizontal: AppSpacing.paddingCardLg,
    vertical: AppSpacing.paddingCardMd,
  );

  @override
  Widget build(BuildContext context) {
    final box = Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceSecondary,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: AppCardInk(onTap: onTap, padding: padding, child: child),
    );
    if (onTap == null) return box;
    return Semantics(button: true, label: semanticLabel, child: box);
  }
}

/// 누르는 카드의 리플 — 버튼과 같은 색 · 시간(InkRipple). 카드 바탕 위 · 글자 아래에 그린다.
/// 바탕(decoration)을 그린 상자 안에 두고, 안쪽 여백은 [padding] 으로 준다 — 리플이 여백까지 덮도록.
/// 카드 색 · 크기는 바꾸지 않는다. 바탕이 브랜드색(action/primary)이면 [splashColor] 에 AppRipple.onBrand(action/primary-press).
/// 카드 안의 다른 버튼(즐겨찾기 · ⋮)을 누르면 그 버튼이 탭을 가져가 카드 리플은 뜨지 않는다.
class AppCardInk extends StatelessWidget {
  const AppCardInk({
    super.key,
    required this.child,
    this.onTap,
    this.padding = EdgeInsets.zero,
    this.borderRadius,
    this.splashColor = AppRipple.onLight,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  /// 리플을 자르는 모서리 — 기본 radius/md 8
  final BorderRadius? borderRadius;
  final Color splashColor;

  @override
  Widget build(BuildContext context) {
    final inner = Padding(padding: padding, child: child);
    if (onTap == null) return inner;
    // 앱 테마의 splashFactory 와 상관없이 InkRipple 로 고정 — AppButton 과 같다
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius ?? BorderRadius.circular(AppRadius.md),
        splashFactory: InkRipple.splashFactory,
        splashColor: splashColor,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        child: inner,
      ),
    );
  }
}

const _dir = 'assets/app/row';

/// medium/h7 14 · 줄 높이 normal
const _h7 = TextStyle(
  leadingDistribution: TextLeadingDistribution.even,
  fontFamily: AppTypography.family,
  fontSize: 14,
  fontWeight: FontWeight.w500,
  height: 1.25,
  letterSpacing: -0.2,
);

// ── Rating ──

/// ratingCourse · ratingGreen — 점 5개 지름 9 · 간격 6(폭 69). 채움 contents/brand · 빈 점 contents/muted
class AppRating extends StatelessWidget {
  const AppRating({super.key, this.rating = 0, this.label = '난이도'});

  final int rating;
  final String label;

  @override
  Widget build(BuildContext context) {
    final r = rating.clamp(0, 5);
    return Semantics(
      label: '$label 5점 중 $r점',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 5; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.paddingContents2xs),
            Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: i < r
                    ? AppColors.contentsBrand
                    : AppColors.contentsMuted,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// courseDifficulty — [코스 medium/h7 contents/secondary → 8 → 점] · 구분선 9(border/tertiary 0.5) · [그린 → 8 → 점], 간격 12
class AppCourseDifficulty extends StatelessWidget {
  const AppCourseDifficulty({super.key, this.course = 0, this.green = 0});

  final int course;
  final int green;

  @override
  Widget build(BuildContext context) {
    Widget part(String name, int v) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(name, style: _h7.copyWith(color: AppColors.contentsSecondary)),
        const SizedBox(width: AppSpacing.gapContentsLg),
        AppRating(rating: v, label: '$name 난이도'),
      ],
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        part('코스', course),
        const SizedBox(width: AppSpacing.gapContents2xl),
        Container(width: 0.5, height: 9, color: AppColors.borderTertiary),
        const SizedBox(width: AppSpacing.gapContents2xl),
        part('그린', green),
      ],
    );
  }
}

// ── State ──

/// Figma state — Remaining | Expiration
enum AppLockerState { remaining, expiration }

/// lockerState — Remaining: "117일" contents/brand(숫자 bold/h6) + " 남음" medium/h7 contents/secondary.
/// Expiration: "이용완료" bold/h6 contents/tertiary. 오른쪽 정렬
class AppLockerStateText extends StatelessWidget {
  const AppLockerStateText({
    super.key,
    this.state = AppLockerState.remaining,
    this.days = 117,
  });

  final AppLockerState state;
  final int days;

  @override
  Widget build(BuildContext context) {
    if (state == AppLockerState.expiration) {
      return Text(
        '이용완료',
        textAlign: TextAlign.right,
        style: AppTypography.boldH6.copyWith(color: AppColors.contentsTertiary),
      );
    }
    final medium = _h7.copyWith(
      height: 20 / 14,
      color: AppColors.contentsSecondary,
    );
    return Text.rich(
      TextSpan(
        style: medium,
        children: [
          TextSpan(
            text: '$days',
            style: AppTypography.boldH6.copyWith(
              color: AppColors.contentsBrand,
            ),
          ),
          TextSpan(
            text: '일',
            style: medium.copyWith(color: AppColors.contentsBrand),
          ),
          const TextSpan(text: ' 남음'),
        ],
      ),
      textAlign: TextAlign.right,
    );
  }
}

/// 게임 배지 — Holeinone · Eagle · Condor · Albatross (Sm 12)
enum AppGameBadge { holeinone, eagle, condor, albatross }

/// gameBadgeSet (Figma 3259:2141) — 배지 12 · 간격 4.
/// 배지마다 켜고 끈다(hasHoleInOne · hasEagle · hasCondor · hasAlbatross). 순서는 늘 홀인원 → 이글 → 콘도르 → 알바트로스.
/// 예전의 number(뒤에서부터 몇 개)는 없앴다 — 나온 기록만 골라 보일 수 없었다 (2026-11-12 시안 수정).
/// [badges] 를 넘기면 has… 대신 그 목록을 쓴다 (개발 추가)
class AppGameBadgeSet extends StatelessWidget {
  const AppGameBadgeSet({
    super.key,
    this.hasHoleInOne = true,
    this.hasEagle = true,
    this.hasCondor = true,
    this.hasAlbatross = true,
    this.badges,
  });

  final bool hasHoleInOne;
  final bool hasEagle;
  final bool hasCondor;
  final bool hasAlbatross;
  final List<AppGameBadge>? badges;

  static const _asset = {
    AppGameBadge.holeinone: 'gameBadgeHoleinoneSm',
    AppGameBadge.eagle: 'gameBadgeEagleSm',
    AppGameBadge.condor: 'gameBadgeCondorSm',
    AppGameBadge.albatross: 'gameBadgeAlbatrossSm',
  };
  static const _name = {
    AppGameBadge.holeinone: '홀인원',
    AppGameBadge.eagle: '이글',
    AppGameBadge.condor: '콘도르',
    AppGameBadge.albatross: '알바트로스',
  };

  @override
  Widget build(BuildContext context) {
    final on = {
      AppGameBadge.holeinone:
          badges?.contains(AppGameBadge.holeinone) ?? hasHoleInOne,
      AppGameBadge.eagle: badges?.contains(AppGameBadge.eagle) ?? hasEagle,
      AppGameBadge.condor: badges?.contains(AppGameBadge.condor) ?? hasCondor,
      AppGameBadge.albatross:
          badges?.contains(AppGameBadge.albatross) ?? hasAlbatross,
    };
    final list = AppGameBadge.values.where((b) => on[b]!).toList();
    if (list.isEmpty) return const SizedBox.shrink();
    return Semantics(
      label: list.map((b) => _name[b]).join(', '),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < list.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.gapContentsSm),
            SvgPicture.asset(
              '$_dir/${_asset[list[i]]}.svg',
              width: 12,
              height: 12,
            ),
          ],
        ],
      ),
    );
  }
}
