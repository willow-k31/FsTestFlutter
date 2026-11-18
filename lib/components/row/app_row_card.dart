import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import '../checkbox/app_checkbox.dart' show AppCheckState;
import '../radio/app_radio.dart' show AppRadioIcon;
import '../chips/app_chips.dart'
    show AppBadge, AppBadgeColor, AppBadgeSize, AppBadgeType;
import '../progress/app_progress.dart'
    show AppProgressContainer, AppProgressState;
import '../textfield/app_textfield.dart' show AppDropdownBox, AppTextfieldState;
import '../card/app_card.dart'
    show
        AppCard,
        AppCardInk,
        AppCourseDifficulty,
        AppGameBadge,
        AppGameBadgeSet;

/// FS 카드 — Figma Row 페이지 › Card (2203:13576).
///
/// course · tournament · history · ticket/type · ticket/subscribed · report/bestScoreCard · report/screenList ·
/// report/trainingList · report/clubList · report/clubDataCard · report/statisticsCard · my/certificateList ·
/// locker/card · event · venue/card · booking/time · booking/seat
///
/// 카드 바탕은 대부분 surface/secondary · radius/md 8 · 좌우 18 · 위아래 16, 폭은 부모를 채운다(시안 324).
/// 에셋: assets/app/row_card/

const _dir = 'assets/app/row_card';

/// primary-green/900 — 진행 예정 D-day (시안 원시 색)
const _green900 = AppRawColors.primaryGreen900;

TextStyle _t(double size, FontWeight w, double lh, double ls, Color c) =>
    TextStyle(
      leadingDistribution: TextLeadingDistribution.even,
      fontFamily: AppTypography.family,
      fontSize: size,
      fontWeight: w,
      height: lh,
      letterSpacing: ls,
      color: c,
    );

TextStyle _h1b(Color c) => _t(20, FontWeight.w700, 30 / 20, -0.3, c);
TextStyle _h2b(Color c) => _t(18, FontWeight.w700, 26 / 18, -0.2, c);
TextStyle _h4b(Color c) => _t(16, FontWeight.w700, 24 / 16, -0.3, c);
TextStyle _h6b(Color c) => _t(14, FontWeight.w700, 20 / 14, -0.2, c);
TextStyle _h7m(Color c) => _t(14, FontWeight.w500, 1.25, -0.2, c);
TextStyle _h8r(Color c) => _t(14, FontWeight.w400, 20 / 14, -0.2, c);
TextStyle _c1m(Color c) => _t(12, FontWeight.w500, 18 / 12, -0.2, c);
TextStyle _s1b(Color c) => _t(24, FontWeight.w700, 1.3, 0, c);

Widget _svg(String name, double w, [double? h]) =>
    SvgPicture.asset('$_dir/$name.svg', width: w, height: h ?? w);

/// 카드 바탕 — Figma common/cardBg (6380:1706). surface/secondary · radius/md 8 · 좌우 18(padding/card/lg) · 위아래 16(padding/card/md)
Widget _card(
  Widget child, {
  EdgeInsets? padding,
  VoidCallback? onTap,
  String? label,
}) {
  final box = Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.surfaceSecondary,
      borderRadius: BorderRadius.circular(AppRadius.md),
    ),
    child: AppCardInk(
      onTap: onTap,
      padding: padding ?? AppCard.padding,
      child: child,
    ),
  );
  return onTap == null
      ? box
      : Semantics(button: true, label: label, child: box);
}

/// 세로 구분선 9 — border/tertiary 0.5
Widget _vline() =>
    Container(width: 0.5, height: 9, color: AppColors.borderTertiary);

/// 가운뎃점 2
Widget _dot() => Container(
  width: 2,
  height: 2,
  decoration: const BoxDecoration(
    color: AppColors.contentsTertiary,
    shape: BoxShape.circle,
  ),
);

/// meta — 스크린 매장 기호 12 → 6 → medium/h7 contents/secondary
Widget _venueMeta(String text) => Row(
  children: [
    _svg('venueSymbolScreenNor', 12, 13),
    const SizedBox(width: AppSpacing.gapContentsMd),
    Expanded(child: Text(text, style: _h7m(AppColors.contentsSecondary))),
  ],
);

Widget _gapW(double w) => SizedBox(width: w);
Widget _gapH(double h) => SizedBox(height: h);

// ── Course ──

/// course — 이름 bold/h2 + 즐겨찾기 24 → 6 → [지역 배지 → 10 → 코스 이름] → 18 → 난이도
class AppCourseCard extends StatelessWidget {
  const AppCourseCard({
    super.key,
    this.title = '롯데스카이힐부여',
    this.region = '전라도',
    this.courses = const ['계백장군', '의자왕'],
    this.course = 0,
    this.green = 0,
    this.bookmarked = false,
    this.onBookmark,
  });

  final String title;
  final String region;
  final List<String> courses;
  final int course;
  final int green;

  /// 즐겨찾기 (개발 추가 — 시안 Off)
  final bool bookmarked;
  final VoidCallback? onBookmark;

  @override
  Widget build(BuildContext context) => _card(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(title, style: _h2b(AppColors.contentsPrimary)),
            ),
            _gapW(AppSpacing.gapContentsMd),
            Semantics(
              button: true,
              selected: bookmarked,
              label: '즐겨찾기',
              child: GestureDetector(
                onTap: onBookmark,
                child: _svg(bookmarked ? 'bookmarkOnLg' : 'bookmarkOffLg', 24),
              ),
            ),
          ],
        ),
        _gapH(AppSpacing.gapContentsMd),
        Row(
          children: [
            AppBadge(text: region),
            _gapW(AppSpacing.gapContentsXl),
            Text(
              courses.join('  |  '),
              style: _h7m(AppColors.contentsSecondary),
            ),
          ],
        ),
        _gapH(AppSpacing.paddingGlobal),
        AppCourseDifficulty(course: course, green: green),
      ],
    ),
  );
}

// ── Tournament ──

/// Figma state — Upcoming | InProgress | End
enum AppCardProgress { upcoming, inProgress, end }

/// 진행 상태 줄 — Upcoming 상태 글 brand + D-day primary-green/900 · InProgress "진행중" brand + D-day secondary · End "종료" tertiary
Widget _progressLine(AppCardProgress state, String upcomingText, String dDay) {
  if (state == AppCardProgress.end)
    return Text('종료', style: _h6b(AppColors.contentsTertiary));
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        state == AppCardProgress.upcoming ? upcomingText : '진행중',
        style: _h6b(AppColors.contentsBrand),
      ),
      _gapW(AppSpacing.gapContentsSm),
      Text(
        dDay,
        style: _h7m(
          state == AppCardProgress.upcoming
              ? _green900
              : AppColors.contentsSecondary,
        ),
      ),
    ],
  );
}

/// tournament — [배지 · 주최/⋮] → 8 → [대회명 bold/h4 · 타수/순위 bold/h1] → 8 → 매장 → 14 → [상태 · D-day · 기간]
class AppTournamentCard extends StatelessWidget {
  const AppTournamentCard({
    super.key,
    this.state = AppCardProgress.upcoming,
    this.badges = const ['공식', 'Q', 'T2'],
    this.hasHonor = true,
    this.texthonor = '닉네임',
    this.hasMore = false,
    this.onMore,
    this.titleContest = '2024 1월 인스프 정모대회2024 1월 인스프 정모대회',
    this.hasSub = true,
    this.textSub = '프렌즈 스크린 관저롯데시네마점',
    this.hasScore = true,
    this.stroke = '133타',
    this.score = '10,230위',
    this.progressState = '진행 예정',
    this.dDay = 'D-115',
    this.date = '01.17 - 03.23',
    this.onTap,
  });

  final AppCardProgress state;
  final List<String> badges;
  final bool hasHonor;
  final String texthonor;
  final bool hasMore;
  final VoidCallback? onMore;
  final String titleContest;
  final bool hasSub;
  final String textSub;
  final bool hasScore;
  final String stroke;
  final String score;
  final String progressState;
  final String dDay;
  final String date;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => _card(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (var i = 0; i < badges.length; i++) ...[
              if (i > 0) _gapW(AppSpacing.gapContentsSm),
              AppBadge(text: badges[i]),
            ],
            const Spacer(),
            if (hasHonor) ...[
              _svg('ownerDefault', 12),
              _gapW(AppSpacing.gapContentsSm),
              Text(texthonor, style: _h7m(AppColors.contentsSecondary)),
            ],
            if (hasMore)
              Semantics(
                button: true,
                label: '더보기',
                child: GestureDetector(
                  onTap: onMore,
                  child: SizedBox(
                    width: 16,
                    height: 16,
                    child: Center(child: _svg('moreVertical', 3, 15)),
                  ),
                ),
              ),
          ],
        ),
        _gapH(AppSpacing.gapContentsLg),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 30),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    titleContest,
                    style: _h4b(AppColors.contentsPrimary),
                  ),
                ),
              ),
              if (hasScore) ...[
                _gapW(AppSpacing.gapContentsLg),
                Text(
                  state == AppCardProgress.end ? score : stroke,
                  style: _h1b(AppColors.contentsPrimary),
                ),
              ],
            ],
          ),
        ),
        if (hasSub) ...[
          _gapH(AppSpacing.gapContentsLg),
          Text(textSub, style: _h7m(AppColors.contentsPrimary)),
        ],
        _gapH(AppSpacing.paddingContentsLg),
        Row(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: _progressLine(state, progressState, dDay),
              ),
            ),
            Text(date, style: _h7m(AppColors.contentsSecondary)),
          ],
        ),
      ],
    ),
    onTap: onTap,
    label: titleContest,
  );
}

// ── Booking History ──

/// Figma state — Upcoming | Used
enum AppHistoryState { upcoming, used }

/// history — [날짜 · 이용 상태 bold/h6] → 6 → [시간 bold/h4 · 타석 bold/s1 24] → 매장 meta
class AppHistoryCard extends StatelessWidget {
  const AppHistoryCard({
    super.key,
    this.state = AppHistoryState.upcoming,
    this.date = '12월 21일',
    this.usage = '레슨 이용완료',
    this.time = '오전 6시',
    this.value = '16번',
    this.venue = '프렌즈 스크린 판교점',
    this.onTap,
  });

  final AppHistoryState state;
  final String date;
  final String usage;
  final String time;
  final String value;
  final String venue;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => _card(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(date, style: _h7m(AppColors.contentsSecondary)),
            ),
            Text(
              usage,
              style: _h6b(
                state == AppHistoryState.used
                    ? AppColors.contentsTertiary
                    : AppColors.contentsBrand,
              ),
            ),
          ],
        ),
        _gapH(AppSpacing.gapContentsMd),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text(time, style: _h4b(AppColors.contentsPrimary))),
            Text(value, style: _s1b(AppColors.contentsPrimary)),
          ],
        ),
        _venueMeta(venue),
      ],
    ),
    onTap: onTap,
    label: '$date $time $value $usage',
  );
}

// ── Ticket (Type) ──

class AppTicketSpec {
  const AppTicketSpec(this.label, this.value);
  final String label;
  final String value;
}

class AppTicketPackageItem {
  const AppTicketPackageItem(this.name, this.specs);
  final String name;
  final List<AppTicketSpec> specs;
}

/// Figma case — Single | Package
enum AppTicketCase { single, package }

const _singleSpecs = [
  AppTicketSpec('1회 이용 시간', '60분'),
  AppTicketSpec('이용 기간', '90일'),
  AppTicketSpec('이용 횟수', '10회'),
];
const _packageItems = [
  AppTicketPackageItem('정기 이용권', [
    AppTicketSpec('하루 이용 시간', '120분'),
    AppTicketSpec('이용 기간', '90일'),
    AppTicketSpec('이용 횟수', '10회'),
  ]),
  AppTicketPackageItem('레슨권 - 박로엘 프로', [
    AppTicketSpec('레슨 시간', '20분'),
    AppTicketSpec('이용 기간', '90일'),
    AppTicketSpec('레슨 횟수', '10회'),
  ]),
];

/// 칸 3개 — 1 : 1 : 0.56. 이름 medium/c1 → 4 → 값 bold/h6, 모두 contents/secondary
Widget _specGrid(List<AppTicketSpec> specs, bool hasCount, double gap) {
  const flex = [100, 100, 56];
  final list = specs.take(hasCount ? 3 : 2).toList();
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (var i = 0; i < 3; i++) ...[
        if (i > 0) _gapW(gap),
        Expanded(
          flex: flex[i],
          child: i < list.length
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      list[i].label,
                      style: _c1m(AppColors.contentsSecondary),
                    ),
                    _gapH(AppSpacing.gapContentsSm),
                    Text(
                      list[i].value,
                      style: _h6b(AppColors.contentsSecondary),
                    ),
                  ],
                )
              : const SizedBox(),
        ),
      ],
    ],
  );
}

/// ticket/type — [이름 bold/h4 · 라디오] → 6 → 가격 bold/h4 brand → 14 → 선 0.5 → 14 → 칸 (Package: 번호 원 16 + 이름 → 10 → 칸, 묶음 사이 20)
class AppTicketTypeCard extends StatelessWidget {
  const AppTicketTypeCard({
    super.key,
    this.ticketCase = AppTicketCase.single,
    this.title,
    this.price = '1,280,000 원',
    this.selected = false,
    this.onSelect,
    this.hasCount = true,
    this.specs = _singleSpecs,
    this.items = _packageItems,
  });

  final AppTicketCase ticketCase;
  final String? title;
  final String price;

  /// 고름 — 라디오 + 테두리 border/brand (개발 추가 · 시안 Off)
  final bool selected;
  final VoidCallback? onSelect;
  final bool hasCount;
  final List<AppTicketSpec> specs;
  final List<AppTicketPackageItem> items;

  @override
  Widget build(BuildContext context) {
    final pkg = ticketCase == AppTicketCase.package;
    final name = title ?? (pkg ? '패키지 이용권 A' : '프렌즈 아카데미 일일 이용권');
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      label: '$name $price',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: AppMotion.colorMs),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.surfaceSecondary,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: selected ? AppColors.borderBrand : Colors.transparent,
          ),
        ),
        child: AppCardInk(
          onTap: onSelect,
          padding: AppCard.padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(name, style: _h4b(AppColors.contentsPrimary)),
                  ),
                  _gapW(AppSpacing.gapContentsMd),
                  AppRadioIcon(
                    state: selected ? AppCheckState.on : AppCheckState.off,
                  ),
                ],
              ),
              _gapH(AppSpacing.gapContentsMd),
              Text(price, style: _h4b(AppColors.contentsBrand)),
              _gapH(AppSpacing.paddingContentsLg),
              Container(height: AppStroke.thin, color: AppColors.borderPrimary),
              _gapH(AppSpacing.paddingContentsLg),
              if (!pkg)
                _specGrid(specs, hasCount, AppSpacing.gapContentsSm)
              else
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) _gapH(AppSpacing.gapContainerSm),
                  Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: AppRawColors.gray900,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${i + 1}',
                          style: _t(
                            10,
                            FontWeight.w700,
                            1,
                            0,
                            AppColors.contentsWhite,
                          ),
                        ),
                      ),
                      _gapW(AppSpacing.gapContentsMd),
                      Expanded(
                        child: Text(
                          items[i].name,
                          style: _h6b(AppColors.contentsPrimary),
                        ),
                      ),
                    ],
                  ),
                  _gapH(AppSpacing.gapContentsXl),
                  _specGrid(items[i].specs, hasCount, AppSpacing.gapContentsLg),
                ],
            ],
          ),
        ),
      ),
    );
  }
}

// ── Ticket (Subscribed) ──

/// Figma state — Default | Pause | Used
enum AppSubscribedState { default_, pause, used }

/// ticket/subscribed — [배지 · 상태] → 8 → 이름 bold/h4 → 8 → 매장 → 18 → 진행 막대(Default · Pause)
class AppTicketSubscribedCard extends StatelessWidget {
  const AppTicketSubscribedCard({
    super.key,
    this.state = AppSubscribedState.default_,
    this.badge = '정기 이용권',
    this.remainingDate = '35일 남음',
    this.statusText = '이용 완료',
    this.ticketName = '패키지 이용권',
    this.venue = '프렌즈 스크린 판교점',
    this.value = 41 / 120,
    this.current = '41분 사용',
    this.total = '120분(하루)',
    this.remaining = '79분 남음',
    this.progressState = AppProgressState.default_,
    this.onTap,
  });

  final AppSubscribedState state;
  final String badge;
  final String remainingDate;
  final String statusText;
  final String ticketName;
  final String venue;
  final double value;
  final String current;
  final String total;
  final String remaining;
  final AppProgressState progressState;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final status = switch (state) {
      AppSubscribedState.default_ => remainingDate,
      AppSubscribedState.pause => '일시정지',
      AppSubscribedState.used => statusText,
    };
    return _card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppBadge(
                size: AppBadgeSize.lg,
                color: AppBadgeColor.grey500,
                text: badge,
              ),
              Expanded(
                child: Text(
                  status,
                  textAlign: TextAlign.right,
                  style: _h6b(
                    state == AppSubscribedState.default_
                        ? AppColors.contentsSecondary
                        : AppColors.contentsTertiary,
                  ),
                ),
              ),
            ],
          ),
          _gapH(AppSpacing.gapContentsLg),
          Text(ticketName, style: _h4b(AppColors.contentsPrimary)),
          _gapH(AppSpacing.gapContentsLg),
          _venueMeta(venue),
          if (state != AppSubscribedState.used) ...[
            _gapH(AppSpacing.paddingGlobal),
            AppProgressContainer(
              state: progressState,
              value: value,
              current: current,
              total: total,
              remaining: remaining,
            ),
          ],
        ],
      ),
      onTap: onTap,
      label: '$badge $ticketName $status',
    );
  }
}

// ── Report ──

/// 값 + 단위 — 값 bold · 단위 regular (같은 16)
Widget _valueUnit(String value, String unit) => Text.rich(
  TextSpan(
    style: _t(16, FontWeight.w400, 24 / 16, -0.3, AppColors.contentsPrimary),
    children: [
      TextSpan(
        text: value,
        style: const TextStyle(
          leadingDistribution: TextLeadingDistribution.even,
          fontWeight: FontWeight.w700,
        ),
      ),
      TextSpan(text: unit),
    ],
  ),
);

/// report/clubList — 높이 60 · 18 · [클럽 bold/h4 + 화살표 16] · 비거리 · 비율 (양 끝 정렬)
class AppReportClubList extends StatelessWidget {
  const AppReportClubList({
    super.key,
    this.clubName = '드라이버',
    this.distance = '175.5',
    this.distanceUnit = 'm',
    this.ratio = '30',
    this.ratioUnit = '%',
    this.onTap,
  });

  final String clubName;
  final String distance;
  final String distanceUnit;
  final String ratio;
  final String ratioUnit;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => _card(
    SizedBox(
      height: 24,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(clubName, style: _h4b(AppColors.contentsPrimary)),
              _gapW(AppSpacing.gapContentsXs),
              _svg('titleForward', 16),
            ],
          ),
          _valueUnit(distance, distanceUnit),
          _valueUnit(ratio, ratioUnit),
        ],
      ),
    ),
    padding: const EdgeInsets.all(AppSpacing.paddingGlobal),
    onTap: onTap,
    label: '$clubName $distance$distanceUnit $ratio$ratioUnit',
  );
}

/// report/bestScoreCard — surface/primary · 테두리 border/brand · radius/xl 16 · 위 20 · 좌우 20 · 아래 18 · 최소 188 · 폭 184.
/// 점수 bold 42 + 단위 light 36 contents/brand → 4 → [배지 → 6 → 코스 bold/h4 2줄] → 10 → 날짜
class AppBestScoreCard extends StatelessWidget {
  const AppBestScoreCard({
    super.key,
    this.scoreNum = '70',
    this.unit = '타',
    this.hasBadge = true,
    this.badges,
    this.ccName = 'Course Name max Case Course Name max Case',
    this.createDate = '2023.12.18',
    this.icon,
    this.onTap,
  });

  final String scoreNum;
  final String unit;
  final bool hasBadge;
  final List<AppGameBadge>? badges;
  final String ccName;
  final String createDate;

  /// 오른쪽 위 게임 모드 (시안 멀티)
  final Widget? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final body = Container(
      width: 184,
      constraints: const BoxConstraints(minHeight: 188),
      decoration: BoxDecoration(
        color: AppColors.surfacePrimary,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.borderBrand),
      ),
      child: AppCardInk(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.paddingContents2xl,
          AppSpacing.paddingContents2xl,
          AppSpacing.paddingContents2xl,
          AppSpacing.paddingGlobal,
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      scoreNum,
                      style: _t(
                        42,
                        FontWeight.w700,
                        1.3,
                        0,
                        AppColors.contentsBrand,
                      ),
                    ),
                    _gapW(AppSpacing.gapContentsXs),
                    Text(
                      unit,
                      style: _t(
                        36,
                        FontWeight.w300,
                        1.25,
                        0,
                        AppColors.contentsBrand,
                      ),
                    ),
                  ],
                ),
                _gapH(AppSpacing.gapContentsSm),
                if (hasBadge) ...[
                  AppGameBadgeSet(badges: badges),
                  _gapH(AppSpacing.gapContentsMd),
                ],
                SizedBox(
                  width: 144,
                  child: Text(
                    ccName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: _h4b(AppColors.contentsPrimary),
                  ),
                ),
                _gapH(AppSpacing.gapContentsXl),
                Text(createDate, style: _h7m(AppColors.contentsSecondary)),
              ],
            ),
            Positioned(
              top: -2,
              right: 1,
              child: icon ?? _svg('gameModeMultiLg', 24),
            ),
          ],
        ),
      ),
    );
    return onTap == null
        ? body
        : Semantics(button: true, label: '$scoreNum$unit $ccName', child: body);
  }
}

/// report 목록 카드 — 위 16 · 아래 12(14) · 좌우 18 · 간격 10 · 최소 88
Widget _listCard(
  Widget top,
  Widget bottom, {
  double bottomPad = AppSpacing.paddingContentsMd,
  VoidCallback? onTap,
  String? label,
}) => _card(
  ConstrainedBox(
    constraints: BoxConstraints(
      minHeight: 88 - AppSpacing.paddingCardMd - bottomPad,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [top, _gapH(AppSpacing.gapContentsXl), bottom],
    ),
  ),
  padding: EdgeInsets.fromLTRB(
    AppSpacing.paddingCardLg,
    AppSpacing.paddingCardMd,
    AppSpacing.paddingCardLg,
    bottomPad,
  ),
  onTap: onTap,
  label: label,
);

/// report/screenList — [날짜 · Q] [모드 · 인원 | 홀] → 10 → [코스 bold/h4 · 배지 → 8 → 점수 bold/s1 24]
class AppReportScreenList extends StatelessWidget {
  const AppReportScreenList({
    super.key,
    this.scoreDate = '12월 18일',
    this.hasBadge = true,
    this.player = '3인',
    this.holeNum = '18H',
    this.ccName = '소피아그린CC',
    this.badges,
    this.scoreNum = '98',
    this.onTap,
  });

  final String scoreDate;
  final bool hasBadge;
  final String player;
  final String holeNum;
  final String ccName;
  final List<AppGameBadge>? badges;
  final String scoreNum;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => _listCard(
    Row(
      children: [
        Text(scoreDate, style: _h7m(AppColors.contentsSecondary)),
        if (hasBadge) ...[
          _gapW(AppSpacing.gapContentsSm),
          const AppBadge(color: AppBadgeColor.grey700, text: 'Q'),
        ],
        const Spacer(),
        _svg('gameModeScrambleSm', 17, 16),
        _gapW(AppSpacing.gapContentsLg),
        Text(player, style: _h7m(AppColors.contentsSecondary)),
        _gapW(AppSpacing.gapContentsLg),
        _vline(),
        _gapW(AppSpacing.gapContentsLg),
        Text(holeNum, style: _h7m(AppColors.contentsSecondary)),
      ],
    ),
    Row(
      children: [
        Expanded(
          child: Text(
            ccName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _h4b(AppColors.contentsPrimary),
          ),
        ),
        _gapW(AppSpacing.gapContentsXl),
        AppGameBadgeSet(badges: badges),
        _gapW(AppSpacing.gapContentsLg),
        Text(scoreNum, style: _s1b(AppColors.contentsPrimary)),
      ],
    ),
    onTap: onTap,
    label: '$scoreDate $ccName $scoreNum',
  );
}

/// report/trainingList — [날짜 · N구 평균] → 10 → [클럽 bold/h4 · 캐리 bold/s1 → 10 → 등급 30] · 아래 14
class AppReportTrainingList extends StatelessWidget {
  const AppReportTrainingList({
    super.key,
    this.clubDate = '12월 10일',
    this.swingCount = '5구 평균',
    this.clubName = '드라이버',
    this.carryValue = '175.5m',
    this.grade,
    this.onTap,
  });

  final String clubDate;
  final String swingCount;
  final String clubName;
  final String carryValue;
  final Widget? grade;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => _listCard(
    Row(
      children: [
        Expanded(
          child: Text(clubDate, style: _h7m(AppColors.contentsSecondary)),
        ),
        Text(swingCount, style: _h7m(AppColors.contentsSecondary)),
      ],
    ),
    Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: Text(clubName, style: _h4b(AppColors.contentsPrimary))),
        Text(carryValue, style: _s1b(AppColors.contentsPrimary)),
        _gapW(AppSpacing.gapContentsXl),
        grade ?? _svg('flaGradeLevelSMd', 30),
      ],
    ),
    bottomPad: AppSpacing.paddingContentsLg,
    onTap: onTap,
    label: '$clubDate $clubName $carryValue',
  );
}

/// Figma underline — Default | Disabled
enum AppClubDataState { default_, disabled }

/// report/clubDataCard — 108 × 108 · 위아래 20 · 간격 10. 이름 regular/h8 → 값 bold/h4 brand. Disabled: 이름 tertiary · "데이터 준비중" medium/h7 secondary
class AppClubDataCard extends StatelessWidget {
  const AppClubDataCard({
    super.key,
    this.title = '캐리',
    this.data = '71.2m',
    this.underline = AppClubDataState.default_,
  });

  final String title;
  final String data;
  final AppClubDataState underline;

  @override
  Widget build(BuildContext context) {
    final off = underline == AppClubDataState.disabled;
    return SizedBox(
      width: 108,
      height: 108,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: _h8r(
              off ? AppColors.contentsTertiary : AppColors.contentsSecondary,
            ),
          ),
          _gapH(AppSpacing.gapContentsXl),
          Text(
            off ? '데이터 준비중' : data,
            style: off
                ? _h7m(AppColors.contentsSecondary)
                : _h4b(AppColors.contentsBrand),
          ),
        ],
      ),
    );
  }
}

/// report/statisticsCard — 78 · 12 · radius/md · 간격 4. On action/primary + 흰 글자 · Off action/secondary
class AppStatisticsCard extends StatelessWidget {
  const AppStatisticsCard({
    super.key,
    this.state = true,
    this.numText = '220.2',
    this.unit = 'm',
    this.statTitle = '비거리',
    this.onTap,
  });

  final bool state;
  final String numText;
  final String unit;
  final String statTitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final fg = state ? AppColors.contentsWhite : AppColors.contentsPrimary;
    return Semantics(
      button: onTap != null,
      selected: state,
      label: '$statTitle $numText$unit',
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: AppMotion.colorMs),
        width: 78,
        constraints: const BoxConstraints(minHeight: 78),
        decoration: BoxDecoration(
          color: state ? AppColors.actionPrimary : AppColors.actionSecondary,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: AppCardInk(
          onTap: onTap,
          padding: const EdgeInsets.all(AppSpacing.paddingContentsMd),
          splashColor: state ? AppRipple.onBrand : AppRipple.onLight,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(numText, style: _h4b(fg)),
                  _gapW(1),
                  Text(unit, style: _h8r(fg)),
                ],
              ),
              _gapH(AppSpacing.gapContentsSm),
              Text(
                statTitle,
                style: _h8r(
                  state ? AppColors.contentsWhite : AppColors.contentsSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// my/certificateList — [날짜 · 홀인원 배지 12 + bold/h6 brand] → 10 → [코스 bold/h4 · 홀 bold/s1]
class AppCertificateList extends StatelessWidget {
  const AppCertificateList({
    super.key,
    this.time = '12월 18일',
    this.bestText = 'Hole In One',
    this.ccName = '소피아그린CC',
    this.holeNum = '18H',
    this.onTap,
  });

  final String time;
  final String bestText;
  final String ccName;
  final String holeNum;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => _listCard(
    Row(
      children: [
        Expanded(child: Text(time, style: _h7m(AppColors.contentsSecondary))),
        _svg('gameBadgeHoleinoneSm', 12),
        _gapW(AppSpacing.gapContentsSm),
        Text(bestText, style: _h6b(AppColors.contentsBrand)),
      ],
    ),
    Row(
      children: [
        Expanded(child: Text(ccName, style: _h4b(AppColors.contentsPrimary))),
        Text(holeNum, style: _s1b(AppColors.contentsPrimary)),
      ],
    ),
    onTap: onTap,
    label: '$time $bestText $ccName',
  );
}

// ── My ──

/// locker/card — [종류 · "117일" brand + " 남음" tertiary] → 8 → 이름 bold/h4 → 8 → 매장 meta
class AppLockerCard extends StatelessWidget {
  const AppLockerCard({
    super.key,
    this.type = '개인 라커',
    this.days = 117,
    this.lockerName = '라커 이름',
    this.venue = '프렌즈 스크린 판교점',
    this.onTap,
  });

  final String type;
  final int days;
  final String lockerName;
  final String venue;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => _card(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(type, style: _h7m(AppColors.contentsSecondary)),
            ),
            Text.rich(
              TextSpan(
                style: _h6b(AppColors.contentsBrand),
                children: [
                  TextSpan(text: '$days일'),
                  TextSpan(
                    text: ' 남음',
                    style: _h6b(AppColors.contentsTertiary),
                  ),
                ],
              ),
            ),
          ],
        ),
        _gapH(AppSpacing.gapContentsLg),
        Text(lockerName, style: _h4b(AppColors.contentsPrimary)),
        _gapH(AppSpacing.gapContentsLg),
        _venueMeta(venue),
      ],
    ),
    onTap: onTap,
    label: '$type $lockerName $days일 남음',
  );
}

// ── Event ──

/// Figma state — Upcoming | InProgress | End | Winners
enum AppEventState { upcoming, inProgress, end, winners }

/// event — 배너 110(radius/md) → 18 → 제목 bold/h4 → 8 → [상태 · D-day · 기간] (Winners: 당첨자 확인 · 날짜 brand · 까지)
class AppEventCard extends StatelessWidget {
  const AppEventCard({
    super.key,
    this.state = AppEventState.upcoming,
    this.image,
    this.eventName = '청룡의 기운을 담아 새롭게 리뉴얼된 광동 버츄얼CC와 행운드득',
    this.stateText = '진행중',
    this.dDay = 'D-115',
    this.date = '2024.01.17 - 2024.03.23',
    this.wDate = '2026.03.27',
    this.onTap,
  });

  final AppEventState state;

  /// 배너 (개발 추가 — 비우면 시안 배너)
  final ImageProvider? image;
  final String eventName;

  /// 진행 상태 글 — 시안은 Upcoming · InProgress 모두 "진행중"
  final String stateText;
  final String dDay;
  final String date;
  final String wDate;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget bottom = state == AppEventState.winners
        ? Row(
            children: [
              Text('당첨자 확인', style: _h7m(AppColors.contentsSecondary)),
              _gapW(AppSpacing.gapContentsSm),
              Text(wDate, style: _h6b(AppColors.contentsBrand)),
              _gapW(AppSpacing.gapContentsSm),
              Text('까지', style: _h7m(AppColors.contentsSecondary)),
            ],
          )
        : Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: state == AppEventState.end
                      ? Text('종료', style: _h6b(AppColors.contentsTertiary))
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              stateText,
                              style: _h6b(AppColors.contentsBrand),
                            ),
                            _gapW(AppSpacing.gapContentsSm),
                            Text(
                              dDay,
                              style: _h7m(
                                state == AppEventState.upcoming
                                    ? _green900
                                    : AppColors.contentsSecondary,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              Text(date, style: _h7m(AppColors.contentsSecondary)),
            ],
          );
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Container(
            height: 110,
            width: double.infinity,
            color: AppColors.surfaceSecondary,
            child: Image(
              image: image ?? const AssetImage('$_dir/eventBanner.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        _gapH(AppSpacing.paddingGlobal),
        Text(eventName, style: _h4b(AppColors.contentsPrimary)),
        _gapH(AppSpacing.gapContentsLg),
        bottom,
      ],
    );
    return onTap == null
        ? body
        : Semantics(
            button: true,
            label: eventName,
            child: AppCardInk(onTap: onTap, child: body),
          );
  }
}

// ── Venue (Bottomsheet) ──

/// Figma state — Close(영업전) | Open(영업중) | New(새로오픈)
enum AppVenueState { close, open, new_ }

/// venue/card — [이름 bold/h4 · 칩(무인 · 쿠폰)] → 4 → [영업 상태 bold/h6 | 주소 regular/h8] → 12 → 시간 줄(간격 8) → 20 → 버튼(간격 8)
class AppVenueCard extends StatelessWidget {
  const AppVenueCard({
    super.key,
    this.state = AppVenueState.close,
    this.rowTitle = 'Title text',
    this.hasChip1 = true,
    this.hasChip2 = true,
    this.address = 'adress text',
    this.line1Day = 'day data',
    this.line1Weekend = 'weekend text',
    this.hasHours = true,
    this.line2Day = 'day data',
    this.line2Weekend = 'weekend text',
    this.hasButton = true,
    this.onReserve,
    this.onCall,
  });

  final AppVenueState state;
  final String rowTitle;
  final bool hasChip1;
  final bool hasChip2;
  final String address;
  final String line1Day;
  final String line1Weekend;
  final bool hasHours;
  final String line2Day;
  final String line2Weekend;
  final bool hasButton;
  final VoidCallback? onReserve;
  final VoidCallback? onCall;

  Widget _hours(Widget badge, String day, String weekend) => Row(
    children: [
      badge,
      _gapW(AppSpacing.gapContentsMd),
      Text(day, style: _h7m(AppColors.contentsSecondary)),
      _gapW(AppSpacing.gapContentsSm),
      _dot(),
      _gapW(AppSpacing.gapContentsSm),
      Text(weekend, style: _h7m(AppColors.contentsSecondary)),
    ],
  );

  /// 테두리 버튼 — 폭 반씩 · 아이콘 16(예약 calendar · 전화 call)
  Widget _button(String label, String icon, VoidCallback? onTap) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(AppSpacing.paddingContentsMd),
        decoration: BoxDecoration(
          color: AppColors.actionTertiary,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: AppColors.borderTertiary,
            width: AppStroke.thin,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _svg(icon, 16),
            _gapW(AppSpacing.gapContentsMd),
            Text(label, style: _h7m(AppColors.contentsSecondary)),
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final (text, color) = switch (state) {
      AppVenueState.close => ('영업전', AppRawColors.primaryGreen400),
      AppVenueState.open => ('영업중', AppColors.contentsBrand),
      AppVenueState.new_ => ('새로오픈', AppColors.contentsSecondary),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(rowTitle, style: _h4b(AppColors.contentsPrimary)),
            if (hasChip1) ...[
              _gapW(AppSpacing.gapContentsMd),
              AppBadge(
                type: AppBadgeType.withIcon,
                color: AppBadgeColor.grey50,
                text: '무인',
                icon: _svg('cashierlessColored', 16),
              ),
            ],
            if (hasChip2) ...[
              _gapW(AppSpacing.gapContentsMd),
              AppBadge(
                type: AppBadgeType.withIcon,
                color: AppBadgeColor.grey50,
                text: '쿠폰',
                icon: _svg('rowCoupon', 16),
              ),
            ],
          ],
        ),
        _gapH(AppSpacing.gapContentsSm),
        Row(
          children: [
            Text(text, style: _h6b(color)),
            _gapW(AppSpacing.gapContentsMd),
            _vline(),
            _gapW(AppSpacing.gapContentsMd),
            Expanded(
              child: Text(
                address,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _h8r(AppColors.contentsSecondary),
              ),
            ),
          ],
        ),
        _gapH(AppSpacing.gapContents2xl),
        _hours(const AppBadge(text: 'Q'), line1Day, line1Weekend),
        if (hasHours) ...[
          _gapH(AppSpacing.gapContentsLg),
          _hours(
            const AppBadge(color: AppBadgeColor.kkoYellow, text: 'T2'),
            line2Day,
            line2Weekend,
          ),
        ],
        if (hasButton) ...[
          _gapH(AppSpacing.gapContainerSm),
          Row(
            children: [
              Expanded(child: _button('예약', 'calendar', onReserve)),
              _gapW(AppSpacing.gapContentsLg),
              Expanded(child: _button('전화', 'call', onCall)),
            ],
          ),
        ],
      ],
    );
  }
}

// ── Booking (Time · Seat) ──

/// booking/time — 18 · [시간 bold/h4 · 상태 bold/h4 + 펼침 24 / 닫기 16]. 펼치면 → 20 → [시작 · 종료 dropdownBox 간격 8].
/// [booked] = Figma After(예약완료 · tertiary) / Before(이용가능 · brand), [open] = Fold(펼침) / More(접힘)
class AppBookingTime extends StatelessWidget {
  const AppBookingTime({
    super.key,
    this.bookingTime = '08:00 ~ 09:00',
    this.booked = false,
    this.open = false,
    this.onToggle,
    this.hasArrow = true,
    this.hasClose = false,
    this.onClose,
    this.start = '08:00',
    this.end = '09:00',
    this.focusStart = true,
    this.onStart,
    this.onEnd,
  });

  final String bookingTime;
  final bool booked;
  final bool open;
  final VoidCallback? onToggle;
  final bool hasArrow;
  final bool hasClose;
  final VoidCallback? onClose;
  final String start;
  final String end;

  /// 지금 고르는 칸 — 시작이면 true (개발 추가)
  final bool focusStart;
  final VoidCallback? onStart;
  final VoidCallback? onEnd;

  @override
  Widget build(BuildContext context) => _card(
    Column(
      children: [
        Semantics(
          button: true,
          expanded: hasArrow ? open : null,
          label: '$bookingTime ${booked ? '예약완료' : '이용가능'}',
          excludeSemantics: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onToggle,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    bookingTime,
                    style: _h4b(AppColors.contentsPrimary),
                  ),
                ),
                Text(
                  booked ? '예약완료' : '이용가능',
                  style: _h4b(
                    booked
                        ? AppColors.contentsTertiary
                        : AppColors.contentsBrand,
                  ),
                ),
                if (hasArrow) ...[
                  _gapW(AppSpacing.gapContentsLg),
                  _svg(open ? 'scorecardBlackFold' : 'scorecardBlackMore', 24),
                ],
                if (hasClose) ...[
                  _gapW(AppSpacing.gapContentsLg),
                  GestureDetector(onTap: onClose, child: _svg('rowClose', 16)),
                ],
              ],
            ),
          ),
        ),
        if (open) ...[
          _gapH(AppSpacing.gapContainerSm),
          Row(
            children: [
              Expanded(
                child: AppDropdownBox(
                  label: '시작',
                  contents: start,
                  state: focusStart
                      ? AppTextfieldState.focus
                      : AppTextfieldState.default_,
                  onTap: onStart,
                ),
              ),
              _gapW(AppSpacing.gapContentsLg),
              Expanded(
                child: AppDropdownBox(
                  label: '종료',
                  contents: end,
                  state: focusStart
                      ? AppTextfieldState.default_
                      : AppTextfieldState.focus,
                  onTap: onEnd,
                ),
              ),
            ],
          ),
        ],
      ],
    ),
    padding: const EdgeInsets.all(AppSpacing.paddingGlobal),
  );
}

/// Figma state — Default | Disabled | Selected
enum AppSeatState { default_, disabled, selected }

/// booking/seat — 120 × 110 · 좌우 18 · 위아래 16 · radius/md. 이름 bold/h4 · 아래 [무인 16 → 4 → 상태 bold/h6].
/// Default surface/secondary · Disabled tertiary(무인 Dim) · Selected surface/primary + 테두리 border/brand + brand
class AppBookingSeat extends StatelessWidget {
  const AppBookingSeat({
    super.key,
    this.state = AppSeatState.default_,
    this.seatName = '1번 프로도프로도',
    this.hasState = true,
    this.isUnmanned = true,
    this.stateText = '이용여부',
    this.onTap,
  });

  final AppSeatState state;
  final String seatName;
  final bool hasState;
  final bool isUnmanned;
  final String stateText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final off = state == AppSeatState.disabled;
    final sel = state == AppSeatState.selected;
    return Semantics(
      button: true,
      enabled: !off,
      selected: sel,
      label: '$seatName $stateText',
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: AppMotion.colorMs),
        width: 120,
        height: 110,
        decoration: BoxDecoration(
          color: sel ? AppColors.surfacePrimary : AppColors.surfaceSecondary,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: sel ? AppColors.borderBrand : Colors.transparent,
          ),
        ),
        child: AppCardInk(
          onTap: off ? null : onTap,
          padding: AppCard.padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(
                  seatName,
                  style: _h4b(
                    off
                        ? AppColors.contentsTertiary
                        : sel
                        ? AppColors.contentsBrand
                        : AppColors.contentsPrimary,
                  ),
                ),
              ),
              if (hasState)
                Row(
                  children: [
                    if (isUnmanned) ...[
                      _svg(off ? 'cashierlessDim' : 'cashierlessColored', 16),
                      _gapW(AppSpacing.gapContentsSm),
                    ],
                    Expanded(
                      child: Text(
                        stateText,
                        style: _h6b(
                          off
                              ? AppColors.contentsTertiary
                              : AppColors.contentsBrand,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
