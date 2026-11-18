import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import '../checkbox/app_checkbox.dart' show AppCheckState, AppCheckboxIcon;
import '../chips/app_chips.dart' show AppBadge, AppBadgeColor, AppBadgeType;
import '../card/app_card.dart' show AppLockerState, AppLockerStateText;

/// FS 화면 전용 목록 한 줄 — Figma Row 페이지 › List (2203:14782).
///
/// - Ranking — rankingListSingle (3420:5994) · rankingListMultiple (3420:6153 — Score | Run)
/// - venue/list (2203:15327 — Close | Open | New) · menu (2203:15451 — Default | MultiText)
/// - point (2203:15312 — Default | Spend) · tournament/handy (2203:15425 — Selected | Default)
/// - locker/list (2203:15410) · comment (2203:15417)
/// - booking/information (2203:15146) · venue/detail (2203:15214) · venue/detailServiceItem (2203:15218)
/// - onboarding (2203:15235) · tournament/information (2203:15307) · video/info (2203:15463) · venue/detailTable (6049:9296)
///
/// 행 폭은 부모를 채운다(시안 324 — venue/list · point 는 좌우 18 을 품은 화면 폭 360).
/// 에셋: assets/app/row_list/ · assets/app/icons/cashierlessColored.svg · assets/app/input/profileSample.png

const _dir = 'assets/app/row_list';

/// 줄 높이 normal 은 1.25
const _h5 = TextStyle(
  leadingDistribution: TextLeadingDistribution.even,
  fontFamily: AppTypography.family,
  fontSize: 16,
  fontWeight: FontWeight.w400,
  height: 1.25,
  letterSpacing: -0.3,
);
const _h7 = TextStyle(
  leadingDistribution: TextLeadingDistribution.even,
  fontFamily: AppTypography.family,
  fontSize: 14,
  fontWeight: FontWeight.w500,
  height: 1.25,
  letterSpacing: -0.2,
);

/// separatorDot 2 · contents/tertiary
Widget _dot() => Container(
  width: 2,
  height: 2,
  decoration: const BoxDecoration(
    color: AppColors.contentsTertiary,
    shape: BoxShape.circle,
  ),
);

/// separatorLine 세로 9 · border/tertiary 0.5
Widget _vline() =>
    Container(width: 0.5, height: 9, color: AppColors.borderTertiary);

/// 사이에 [gap] 을 넣어 늘어놓는다
List<Widget> _gap(List<Widget> xs, double gap, {bool vertical = false}) => [
  for (var i = 0; i < xs.length; i++) ...[
    if (i > 0) vertical ? SizedBox(height: gap) : SizedBox(width: gap),
    xs[i],
  ],
];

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

// ── Ranking ──

/// rankingListSingle — 위아래 4 · 간격 8. [순위 28 regular/h5 → 4 → 닉네임 bold/h4 최대 150 · 행운 16] … [기록 regular/h8 간격 4]
class AppRankingListSingle extends StatelessWidget {
  const AppRankingListSingle({
    super.key,
    this.ranking = '999',
    this.nickname = '삼나무',
    this.hasLuckIcon = true,
    this.hasResult = true,
    this.valueComplete = '완주 3회',
    this.valueJoin = '참가 4회',
    this.hasStroke = true,
    this.valueStroke = '85타',
  });

  final String ranking;
  final String nickname;
  final bool hasLuckIcon;
  final bool hasResult;
  final String valueComplete;
  final String valueJoin;
  final bool hasStroke;
  final String valueStroke;

  @override
  Widget build(BuildContext context) {
    final rec = AppTypography.regularH8.copyWith(
      color: AppColors.contentsPrimary,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.paddingContents3xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                SizedBox(
                  width: 28,
                  child: Text(
                    ranking,
                    textAlign: TextAlign.center,
                    style: _h5.copyWith(color: AppColors.contentsPrimary),
                  ),
                ),
                const SizedBox(width: AppSpacing.gapContentsSm),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 150),
                  child: Text(
                    nickname,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.boldH4.copyWith(
                      color: AppColors.contentsPrimary,
                    ),
                  ),
                ),
                if (hasLuckIcon) ...[
                  const SizedBox(width: AppSpacing.gapContentsSm),
                  SvgPicture.asset(
                    '$_dir/rowEventLucky.svg',
                    width: 16,
                    height: 16,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.gapContentsLg),
          ..._gap([
            if (hasResult)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: _gap([
                  Text(valueComplete, style: rec),
                  _dot(),
                  Text(valueJoin, style: rec),
                ], AppSpacing.gapContentsSm),
              ),
            if (hasStroke) Text(valueStroke, style: rec),
          ], AppSpacing.gapContentsSm),
        ],
      ),
    );
  }
}

/// Figma type — Score(거리 · 속도) | Run(완주 · 참가)
enum AppRankingType { score, run }

/// rankingListMultiple — 두 줄 · 간격 6. 1줄: 순위 28 → 4 → 닉네임 bold/h4 … 영상 24.
/// 2줄(높이 24): 빈 칸 32 → 기록 regular/h8(간격 4) → 8 · 구분선 · 8 → 매장 contents/secondary
class AppRankingListMultiple extends StatelessWidget {
  const AppRankingListMultiple({
    super.key,
    this.type = AppRankingType.score,
    this.ranking = '999',
    this.nickname = '삼나무',
    this.recordDistance = '316.2m',
    this.recordSpeed = '87m/s',
    this.completed = 52,
    this.joined = 70,
    this.recordStore = '동탄그란비아스타점',
    this.onVideo,
  });

  final AppRankingType type;
  final String ranking;
  final String nickname;
  final String recordDistance;
  final String recordSpeed;
  final int completed;
  final int joined;
  final String recordStore;

  /// 영상 버튼 (개발 추가)
  final VoidCallback? onVideo;

  @override
  Widget build(BuildContext context) {
    final r = AppTypography.regularH8;
    final record = type == AppRankingType.score
        ? [
            Text(
              recordDistance,
              style: r.copyWith(color: AppColors.contentsBrand),
            ),
            _dot(),
            Text(
              recordSpeed,
              style: r.copyWith(color: AppColors.contentsPrimary),
            ),
          ]
        : [
            Text.rich(
              TextSpan(
                style: r.copyWith(color: AppColors.contentsPrimary),
                children: [
                  const TextSpan(text: '완주 '),
                  TextSpan(
                    text: '$completed',
                    style: const TextStyle(
                      leadingDistribution: TextLeadingDistribution.even,
                      color: AppColors.contentsBrand,
                    ),
                  ),
                ],
              ),
            ),
            _dot(),
            Text(
              '참가 $joined',
              style: r.copyWith(color: AppColors.contentsPrimary),
            ),
          ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            SizedBox(
              width: 28,
              child: Text(
                ranking,
                textAlign: TextAlign.center,
                style: _h5.copyWith(color: AppColors.contentsPrimary),
              ),
            ),
            const SizedBox(width: AppSpacing.gapContentsSm),
            Expanded(
              child: Text(
                nickname,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.boldH4.copyWith(
                  color: AppColors.contentsPrimary,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.gapContentsLg),
            _tap(
              SvgPicture.asset(
                '$_dir/rowVideoDefault.svg',
                width: 24,
                height: 24,
              ),
              onVideo,
              label: '$nickname 영상 보기',
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.gapContentsMd),
        SizedBox(
          height: 24,
          child: Row(
            children: [
              const SizedBox(width: 32),
              const SizedBox(width: AppSpacing.gapContentsSm),
              ..._gap(record, AppSpacing.gapContentsSm),
              const SizedBox(width: AppSpacing.gapContentsLg),
              _vline(),
              const SizedBox(width: AppSpacing.gapContentsLg),
              Expanded(
                child: Text(
                  recordStore,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: r.copyWith(color: AppColors.contentsSecondary),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Venue (List) ──

/// Figma state — Close(영업전 primary-green/400) | Open(영업중 contents/brand) | New(새로오픈 contents/secondary)
enum AppVenueState { close, open, new_ }

/// 영업 시간 한 줄 — 글자 배지(Q grey900 · T2 kkoYellow) · 요일 · 주말
class AppVenueHours {
  const AppVenueHours({
    required this.badge,
    this.badgeColor = AppBadgeColor.grey900,
    required this.day,
    required this.weekend,
  });

  final String badge;
  final AppBadgeColor badgeColor;
  final String day;
  final String weekend;
}

const _sampleHours = [
  AppVenueHours(
    badge: 'Q',
    day: '평일 10:00 - 24:00',
    weekend: '주말 09:00 - 24:00',
  ),
  AppVenueHours(
    badge: 'T2',
    badgeColor: AppBadgeColor.kkoYellow,
    day: '평일 10:00 - 22:00',
    weekend: '주말 휴무',
  ),
];

/// venue/list — 좌우 18 · 위아래 20. 위(이름 bold/h4 + 칩 간격 6 → 4 → 상태 bold/h6 · 구분선 · 주소 regular/h8)
/// → 12 → 영업 시간 줄(배지 → 6 → 요일 medium/h7 · 점 · 주말, 줄 간격 8)
class AppVenueList extends StatelessWidget {
  const AppVenueList({
    super.key,
    this.state = AppVenueState.close,
    this.rowTitle = '프렌즈 스크린 한남점',
    this.address = '서울 용산구 한남대로 42',
    this.hasChip1 = true,
    this.hasChip2 = true,
    this.hours = _sampleHours,
    this.onTap,
  });

  final AppVenueState state;
  final String rowTitle;
  final String address;
  final bool hasChip1;
  final bool hasChip2;
  final List<AppVenueHours> hours;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (stateText, stateColor) = switch (state) {
      AppVenueState.close => ('영업전', AppRawColors.primaryGreen400),
      AppVenueState.open => ('영업중', AppColors.contentsBrand),
      AppVenueState.new_ => ('새로오픈', AppColors.contentsSecondary),
    };
    final hourStyle = _h7.copyWith(color: AppColors.contentsSecondary);
    final body = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingGlobal,
        vertical: AppSpacing.paddingContents2xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: _gap([
              Text(
                rowTitle,
                style: AppTypography.boldH4.copyWith(
                  color: AppColors.contentsPrimary,
                ),
              ),
              if (hasChip1)
                const AppBadge(type: AppBadgeType.withIcon, text: '무인'),
              if (hasChip2)
                AppBadge(
                  type: AppBadgeType.withIcon,
                  text: '쿠폰',
                  icon: SvgPicture.asset(
                    '$_dir/rowCoupon.svg',
                    width: 16,
                    height: 16,
                  ),
                ),
            ], AppSpacing.gapContentsMd),
          ),
          const SizedBox(height: AppSpacing.gapContentsSm),
          Row(
            children: [
              Text(
                stateText,
                style: AppTypography.boldH6.copyWith(color: stateColor),
              ),
              const SizedBox(width: AppSpacing.gapContentsMd),
              _vline(),
              const SizedBox(width: AppSpacing.gapContentsMd),
              Expanded(
                child: Text(
                  address,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.regularH8.copyWith(
                    color: AppColors.contentsSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gapContents2xl),
          ..._gap(
            [
              for (final h in hours)
                Row(
                  children: [
                    AppBadge(text: h.badge, color: h.badgeColor),
                    const SizedBox(width: AppSpacing.gapContentsMd),
                    ..._gap([
                      Text(h.day, style: hourStyle),
                      _dot(),
                      Text(h.weekend, style: hourStyle),
                    ], AppSpacing.gapContentsSm),
                  ],
                ),
            ],
            AppSpacing.gapContentsLg,
            vertical: true,
          ),
        ],
      ),
    );
    return _tap(body, onTap, label: rowTitle);
  }
}

// ── Menu ──

/// menu — 아이콘 칸 36(surface/secondary · radius/md 8 · 아이콘 22) → 12 → medium/h10 15/20 contents/secondary.
/// [textMenu] 가 여럿이면 MultiText(점 간격 6)
class AppMenuRow extends StatelessWidget {
  const AppMenuRow({
    super.key,
    this.textMenu = const ['Menu Text'],
    this.icon,
    this.onTap,
  });

  final List<String> textMenu;

  /// Figma icon (instance swap) — 비우면 bookinglist 22
  final Widget? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(
      leadingDistribution: TextLeadingDistribution.even,
      fontFamily: AppTypography.family,
      fontSize: 15,
      fontWeight: FontWeight.w500,
      height: 20 / 15,
      letterSpacing: -0.2,
      color: AppColors.contentsSecondary,
    );
    final row = Row(
      children: [
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.surfaceSecondary,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child:
              icon ??
              SvgPicture.asset(
                '$_dir/bookinglistGreen.svg',
                width: 22,
                height: 22,
              ),
        ),
        const SizedBox(width: AppSpacing.gapContents2xl),
        Expanded(
          child: textMenu.length == 1
              ? Text(textMenu.first, style: style)
              : Row(
                  children: _gap([
                    for (var i = 0; i < textMenu.length; i++) ...[
                      if (i > 0) _dot(),
                      Text(textMenu[i], style: style),
                    ],
                  ], AppSpacing.gapContentsMd),
                ),
        ),
      ],
    );
    return _tap(row, onTap, label: textMenu.join(', '));
  }
}

// ── Point/Cash ──

/// Figma state — Default(적립 contents/brand) | Spend(사용 contents/error)
enum AppPointState { default_, spend }

/// point — 화면 폭(시안 360) · 좌우 18 · 위아래 14 · 간격 8. 제목 regular/h5 → 8 → 보조 medium/h7 · 포인트 regular/h5 → 8 → 기한 medium/h7 contents/tertiary
class AppPointRow extends StatelessWidget {
  const AppPointRow({
    super.key,
    this.state = AppPointState.default_,
    this.title = '혜택) 매일 골프운세 확인하고',
    this.buy = '2024.1.21 (카카오골프예약)',
    this.point = '+1,000',
    this.remaining = '2024.9.1 까지',
  });

  final AppPointState state;
  final String title;
  final String buy;
  final String point;
  final String remaining;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingGlobal,
        vertical: AppSpacing.paddingContentsLg,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: _h5.copyWith(color: AppColors.contentsPrimary),
                ),
                const SizedBox(height: AppSpacing.gapContentsLg),
                Text(
                  buy,
                  style: _h7.copyWith(color: AppColors.contentsSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.gapContentsLg),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                point,
                style: _h5.copyWith(
                  color: state == AppPointState.spend
                      ? AppColors.contentsError
                      : AppColors.contentsBrand,
                ),
              ),
              const SizedBox(height: AppSpacing.gapContentsLg),
              Text(
                remaining,
                style: _h7.copyWith(color: AppColors.contentsTertiary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Tournament Setting ──

/// tournament/handy — 체크 행(48, Figma state Selected = 체크 On) → 10 → 범위 3칸(부터 · 까지 · 적용, 간격 12) · 아래 20.
/// 칸: 아래 border/tertiary 1 · 위아래 8 · 오른쪽 10, 값 regular/h5 + 꼬리 bold/h4 contents/secondary
class AppTournamentHandy extends StatelessWidget {
  const AppTournamentHandy({
    super.key,
    this.checked = AppCheckState.on,
    this.onChanged,
    this.textTitle = '핸디 적용',
    this.from = '-72타',
    this.to = '22타',
    this.apply = '10타',
  });

  final AppCheckState checked;
  final ValueChanged<AppCheckState>? onChanged;
  final String textTitle;
  final String from;
  final String to;
  final String apply;

  Widget _item(String value, String tail) => Expanded(
    child: Container(
      padding: const EdgeInsets.only(
        top: AppSpacing.paddingContentsXs,
        bottom: AppSpacing.paddingContentsXs,
        right: AppSpacing.paddingContentsSm,
      ),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.borderTertiary)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              value,
              style: _h5.copyWith(color: AppColors.contentsPrimary),
            ),
          ),
          Text(
            tail,
            style: AppTypography.boldH4.copyWith(
              color: AppColors.contentsSecondary,
            ),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.paddingContainerSm),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            checked: checked == AppCheckState.on,
            label: textTitle,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onChanged?.call(
                checked == AppCheckState.on
                    ? AppCheckState.off
                    : AppCheckState.on,
              ),
              child: SizedBox(
                height: 48,
                child: Row(
                  children: [
                    AppCheckboxIcon(state: checked),
                    const SizedBox(width: AppSpacing.gapContentsXl),
                    Text(
                      textTitle,
                      style: _h5.copyWith(color: AppColors.contentsPrimary),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.gapContentsXl),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _gap([
              _item(from, '부터'),
              _item(to, '까지'),
              _item(apply, '적용'),
            ], AppSpacing.gapContents2xl),
          ),
        ],
      ),
    );
  }
}

// ── Locker · Comment ──

/// locker/list — 좌우 6 · 위아래 18 · 간격 6. 위: 매장 medium/h7 … lockerState. 아래(간격 12): 번호 bold/h4 · 기간 medium/h7 contents/secondary
class AppLockerList extends StatelessWidget {
  const AppLockerList({
    super.key,
    this.venueName = '프렌즈 아카데미 한남점',
    this.lockerNum = '어피치-9',
    this.date = '2024.05.15 - 2025.04.15',
    this.days = 117,
  });

  final String venueName;
  final String lockerNum;
  final String date;

  /// 남은 날 — 0 이하면 이용완료 (개발 추가)
  final int days;

  @override
  Widget build(BuildContext context) {
    final live = days > 0;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingContents2xs,
        vertical: AppSpacing.paddingGlobal,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  venueName,
                  style: _h7.copyWith(color: AppColors.contentsPrimary),
                ),
              ),
              AppLockerStateText(
                state: live
                    ? AppLockerState.remaining
                    : AppLockerState.expiration,
                days: days,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gapContentsMd),
          Text(
            lockerNum,
            style: AppTypography.boldH4.copyWith(
              color: live
                  ? AppColors.contentsPrimary
                  : AppColors.contentsTertiary,
            ),
          ),
          const SizedBox(height: AppSpacing.gapContents2xl),
          Text(date, style: _h7.copyWith(color: AppColors.contentsSecondary)),
        ],
      ),
    );
  }
}

/// comment — 프로필 36 원 → 12 → 글(간격 6): 닉네임 bold/h4 + 글 regular/h5 · 날짜 regular/h8 contents/secondary + 신고 bold
class AppCommentRow extends StatelessWidget {
  const AppCommentRow({
    super.key,
    this.nickname = 'golfwithaimee',
    this.text = '이미 짱인데요!',
    this.date = '1일 전',
    this.hasReport = true,
    this.onReport,
    this.profile,
  });

  final String nickname;
  final String text;
  final String date;
  final bool hasReport;
  final VoidCallback? onReport;

  /// 프로필 사진 (개발 추가 — 비우면 시안 사진)
  final ImageProvider? profile;

  @override
  Widget build(BuildContext context) {
    final meta = AppTypography.regularH8.copyWith(
      color: AppColors.contentsSecondary,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipOval(
          child: Image(
            image:
                profile ??
                const AssetImage('assets/app/input/profileSample.png'),
            width: 36,
            height: 36,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
        const SizedBox(width: AppSpacing.gapContents2xl),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: nickname,
                      style: AppTypography.boldH4.copyWith(
                        color: AppColors.contentsPrimary,
                      ),
                    ),
                    const TextSpan(text: ' '),
                    TextSpan(
                      text: text,
                      style: _h5.copyWith(
                        height: 20 / 16,
                        color: AppColors.contentsPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.gapContentsMd),
              Row(
                children: [
                  Text(date, style: meta),
                  if (hasReport) ...[
                    const SizedBox(width: AppSpacing.gapContentsMd),
                    _tap(
                      Text(
                        '신고',
                        style: meta.copyWith(fontWeight: FontWeight.w700),
                      ),
                      onReport ?? () {},
                      label: '신고',
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Information/Detail ──

/// Figma type — OnlyText(이름 contents/secondary) | WithIcon(이름 brand · 타이머 16)
enum AppBookingInfoType { onlyText, withIcon }

/// booking/information — 최소 48 · 위아래 14. bold/h4 이름(flex) · 값 contents/brand. 간격 OnlyText 8 · WithIcon 4
class AppBookingInformation extends StatelessWidget {
  const AppBookingInformation({
    super.key,
    this.type = AppBookingInfoType.onlyText,
    this.label,
    this.value,
  });

  final AppBookingInfoType type;
  final String? label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final icon = type == AppBookingInfoType.withIcon;
    final style = AppTypography.boldH4;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.paddingContentsLg,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label ?? (icon ? '예약 결제 유효 시간' : '최종 결제 금액'),
                style: style.copyWith(
                  color: icon
                      ? AppColors.contentsBrand
                      : AppColors.contentsSecondary,
                ),
              ),
            ),
            SizedBox(
              width: icon ? AppSpacing.gapContentsSm : AppSpacing.gapContentsLg,
            ),
            if (icon) ...[
              SvgPicture.asset('$_dir/timer.svg', width: 16, height: 16),
              const SizedBox(width: AppSpacing.gapContentsSm),
            ],
            Semantics(
              liveRegion: icon,
              child: Text(
                value ?? (icon ? '04:59' : '1,280,000원'),
                style: style.copyWith(color: AppColors.contentsBrand),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Figma type — Notice(매장 공지) | Voucher(이용권 설명 + 펼침 화살표)
enum AppVenueDetailType { notice, voucher }

/// venue/detail — 간격 10. Notice: 제목 bold/h4 → 본문 regular/h8 14/22. Voucher: 제목 bold/h4 + 화살표 24 → 설명 regular/h8 contents/secondary
class AppVenueDetail extends StatelessWidget {
  const AppVenueDetail({
    super.key,
    this.type = AppVenueDetailType.notice,
    this.label,
    this.contents,
    this.hasArrow = true,
    this.open = false,
    this.onToggle,
  });

  final AppVenueDetailType type;
  final String? label;
  final String? contents;
  final bool hasArrow;

  /// 펼침 (개발 추가)
  final bool open;
  final VoidCallback? onToggle;

  static const _notice =
      '광동제약과 함께 하는 이번 대회는\n반얀트리호텔 숙박권, 신세계 상품권 및 광동제약의 건강식품 등 알차게 구성되어 있습니다.\n골프 못쳐도 당첨되는 스크린 골프대회!\n지금 바로 참여하세요.';

  @override
  Widget build(BuildContext context) {
    final title = AppTypography.boldH4.copyWith(
      color: AppColors.contentsPrimary,
    );
    if (type == AppVenueDetailType.notice) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(header: true, child: Text(label ?? '매장 공지', style: title)),
          const SizedBox(height: AppSpacing.gapContentsXl),
          Text(
            contents ?? _notice,
            style: AppTypography.regularH8.copyWith(
              height: 22 / 14,
              color: AppColors.contentsPrimary,
            ),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          button: true,
          expanded: hasArrow ? open : null,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onToggle,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: Text(label ?? '시간제 이용권', style: title)),
                if (hasArrow) ...[
                  const SizedBox(width: AppSpacing.gapContentsLg),
                  AnimatedRotation(
                    turns: open ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: SvgPicture.asset(
                      '$_dir/scorecardBlackMore.svg',
                      width: 24,
                      height: 24,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.gapContentsXl),
        Text(
          contents ?? '하루동안 정해진 이용 시간 내에서 일정 기간 동안 사용 가능해요.',
          style: AppTypography.regularH8.copyWith(
            color: AppColors.contentsSecondary,
          ),
        ),
      ],
    );
  }
}

/// venue/detailServiceItem — 이름 regular/h8 … 수량 bold/h6, 둘 다 contents/primary
class AppVenueDetailServiceItem extends StatelessWidget {
  const AppVenueDetailServiceItem({
    super.key,
    this.serviceItem = '프렌즈 스크린 Q',
    this.itemNum = '3대',
  });

  final String serviceItem;
  final String itemNum;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(
          serviceItem,
          style: AppTypography.regularH8.copyWith(
            color: AppColors.contentsPrimary,
          ),
        ),
      ),
      Text(
        itemNum,
        textAlign: TextAlign.right,
        style: AppTypography.boldH6.copyWith(color: AppColors.contentsPrimary),
      ),
    ],
  );
}

/// Figma type — PassTable3(1 : 1 : 1.1) | PassTable4(1 : 1 : 1 : 1.7)
enum AppPassTableType { passTable3, passTable4 }

/// venue/detailTable — 이용권 표 한 줄 · regular/h5 contents/secondary · 앞 칸 가운데, 금액 오른쪽
class AppVenueDetailTable extends StatelessWidget {
  const AppVenueDetailTable({
    super.key,
    this.type = AppPassTableType.passTable3,
    this.cells,
  });

  final AppPassTableType type;
  final List<String>? cells;

  @override
  Widget build(BuildContext context) {
    final four = type == AppPassTableType.passTable4;
    final c =
        cells ??
        (four
            ? const ['60분', '1회', '360일', '800,000원']
            : const ['360일', '60분', '800,000원']);
    final flex = four ? const [10, 10, 10, 17] : const [10, 10, 11];
    return Row(
      children: [
        for (var i = 0; i < c.length && i < flex.length; i++)
          Expanded(
            flex: flex[i],
            child: Text(
              c[i],
              textAlign: i == c.length - 1 ? TextAlign.right : TextAlign.center,
              style: _h5.copyWith(color: AppColors.contentsSecondary),
            ),
          ),
      ],
    );
  }
}

/// onboarding — 제목 줄(점 3 → 8 → bold/h4 → 8 → 배지 "필수") → 8 → 설명(왼쪽 12) medium/h7 contents/secondary
class AppOnboardingRow extends StatelessWidget {
  const AppOnboardingRow({
    super.key,
    this.rowTitle = '위치',
    this.rowContents = '주위에 가까운 매장을 찾기 위해 위치 정보를\n사용합니다.',
    this.badge,
  });

  final String rowTitle;
  final String rowContents;

  /// Figma badge (instance swap) — 비우면 "필수" grey900
  final Widget? badge;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Row(
        children: _gap([
          Container(
            width: 3,
            height: 3,
            decoration: const BoxDecoration(
              color: AppColors.contentsPrimary,
              shape: BoxShape.circle,
            ),
          ),
          Text(
            rowTitle,
            style: AppTypography.boldH4.copyWith(
              color: AppColors.contentsPrimary,
            ),
          ),
          badge ?? const AppBadge(text: '필수'),
        ], AppSpacing.gapContentsLg),
      ),
      const SizedBox(height: AppSpacing.gapContentsLg),
      Padding(
        padding: const EdgeInsets.only(left: AppSpacing.paddingContentsMd),
        child: Text(
          rowContents,
          style: _h7.copyWith(color: AppColors.contentsSecondary),
        ),
      ),
    ],
  );
}

/// tournament/information — 제목 bold/h4 → 8 → 본문 regular/h5 16/28 contents/primary · 예시 contents/secondary
class AppTournamentInformation extends StatelessWidget {
  const AppTournamentInformation({
    super.key,
    this.label = '핸디 (타수)',
    this.cont = '18홀 기준, 몇 회 완주하면, 핸디를 몇 타 부여할지 선택할 수 있어요.',
    this.hasSub = true,
    this.sub = '[예시] 3라운드를 완주하면, 1타 핸디 설정하는 경우 → 6라운드 완주시 2타 핸디 적용',
  });

  final String label;
  final String cont;
  final bool hasSub;
  final String sub;

  @override
  Widget build(BuildContext context) {
    final body = _h5.copyWith(height: 28 / 16);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          header: true,
          child: Text(
            label,
            style: AppTypography.boldH4.copyWith(
              color: AppColors.contentsPrimary,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.gapContentsLg),
        Text(cont, style: body.copyWith(color: AppColors.contentsPrimary)),
        if (hasSub)
          Text(sub, style: body.copyWith(color: AppColors.contentsSecondary)),
      ],
    );
  }
}

/// video/info — 이름 bold/h2 18/26 … 값 bold/h2 + 단위 regular/h3 18, 모두 contents/primary
class AppVideoInfo extends StatelessWidget {
  const AppVideoInfo({
    super.key,
    this.label = '남은 거리',
    this.value = '40.0',
    this.unit = 'm',
  });

  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final b = AppTypography.boldH2.copyWith(color: AppColors.contentsPrimary);
    return Row(
      children: [
        Expanded(child: Text(label, style: b)),
        Text(value, style: b),
        Text(
          unit,
          style: AppTypography.regularH3L18.copyWith(
            height: 1.25,
            color: AppColors.contentsPrimary,
          ),
        ),
      ],
    );
  }
}
