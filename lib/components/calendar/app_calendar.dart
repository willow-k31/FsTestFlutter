import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 달력 — Figma Calendar 페이지 (2200:10681).
///
/// Day Number
/// - calendarNumber (2200:10733) — 원 42 · 숫자 bold/h4 16/24. state Default | Selected | Disabled | Today, hasRest(점 dot1 · dot2)
/// Date
/// - calendarDayHistory (2200:10816) — 예약 내역: 원 42 + 아이콘 줄(아카데미 · 스크린 12). usageStatus History | Upcoming, selected
/// - calendarDayBooking (2200:10754) — 통합 예약: 요일(regular/h8) → 16 → 원 42
/// Week
/// - calendarWeek (2200:10764) — calendarDayBooking 간격 4 + addSlot(가로 스크롤)
/// Month (시안 예시 2200:10837 · 2200:10775) — AppCalendarMonthBooking · AppCalendarMonthHistory 는 개발 추가
///
/// 에셋: assets/app/venue/venueSymbolAcademyNor.svg · venueSymbolScreenNor.svg

const appWeekdays = ['일', '월', '화', '수', '목', '금', '토'];

/// Figma state — Default | Selected | Disabled | Today
enum AppCalendarState { default_, selected, disabled, today }

/// calendarNumber — 원 42 · radius/full. 숫자 Default contents/secondary · Selected contents/brand 채움 + 흰 글자 ·
/// Disabled contents/tertiary · Today contents/brand. Rest 점 — 위 35 · 지름 6, 둘이면 가운데에서 3씩 비켜 나란히
class AppCalendarNumber extends StatelessWidget {
  const AppCalendarNumber({
    super.key,
    this.number = 4,
    this.state = AppCalendarState.default_,
    this.dot1 = false,
    this.dot2 = false,
    this.onTap,
    this.semanticsLabel,
  });

  final int number;
  final AppCalendarState state;

  /// Figma Rest › dot1 (#FF9D88)
  final bool dot1;

  /// Figma Rest › dot2 (#8CD6FF)
  final bool dot2;

  /// 누르면 고른다 (개발 추가)
  final VoidCallback? onTap;

  /// 화면 낭독용 날짜 — "5월 15일" (개발 추가)
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      AppCalendarState.default_ => AppColors.contentsSecondary,
      AppCalendarState.selected => AppColors.contentsWhite,
      AppCalendarState.disabled => AppColors.contentsTertiary,
      AppCalendarState.today => AppColors.contentsBrand,
    };
    final both = dot1 && dot2;
    Widget dot(Color c, double left) => Positioned(
      left: left,
      top: 35,
      child: Container(
        width: 6,
        height: 6,
        decoration: BoxDecoration(color: c, shape: BoxShape.circle),
      ),
    );
    final body = AnimatedContainer(
      duration: const Duration(milliseconds: AppMotion.colorMs),
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: state == AppCalendarState.selected
            ? AppColors.contentsBrand
            : null,
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              '$number',
              style: AppTypography.boldH4.copyWith(color: color),
            ),
          ),
          if (dot1) dot(AppRawColors.secondary1, both ? 15 : 18),
          if (dot2) dot(AppRawColors.secondary4, both ? 21 : 18),
        ],
      ),
    );
    return Semantics(
      button: onTap != null,
      enabled: state != AppCalendarState.disabled,
      selected: state == AppCalendarState.selected,
      label: semanticsLabel ?? '$number일',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: state == AppCalendarState.disabled ? null : onTap,
        child: body,
      ),
    );
  }
}

/// Figma usageStatus — History(지난 이용) | Upcoming(다가올 예약)
enum AppCalendarUsage { history, upcoming }

/// calendarDayHistory — 42 × 48. 원 42(아래로 -8 겹침) → 아이콘 12 · 간격 2.
/// 아이콘 History contents/tertiary · Upcoming contents/brand. selected 면 원 contents/muted-alt
class AppCalendarDayHistory extends StatelessWidget {
  const AppCalendarDayHistory({
    super.key,
    this.number = 1,
    this.usageStatus = AppCalendarUsage.history,
    this.selected = false,
    this.hasIconAcademy = true,
    this.hasIconScreen = true,
    this.today = false,
    this.onTap,
    this.semanticsLabel,
  });

  final int number;
  final AppCalendarUsage usageStatus;
  final bool selected;
  final bool hasIconAcademy;
  final bool hasIconScreen;

  /// 오늘 — 숫자 contents/brand (개발 추가 · 시안 Month 예시의 16)
  final bool today;
  final VoidCallback? onTap;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final tint = ColorFilter.mode(
      usageStatus == AppCalendarUsage.upcoming
          ? AppColors.contentsBrand
          : AppColors.contentsTertiary,
      BlendMode.srcIn,
    );
    return Semantics(
      button: onTap != null,
      selected: selected,
      label: semanticsLabel ?? '$number일',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 48,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: AppMotion.colorMs),
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? AppColors.contentsMutedAlt : null,
                ),
                child: Text(
                  '$number',
                  style: AppTypography.boldH4.copyWith(
                    color: today
                        ? AppColors.contentsBrand
                        : AppColors.contentsSecondary,
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: 34,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (hasIconAcademy)
                      SvgPicture.asset(
                        'assets/app/venue/venueSymbolAcademyNor.svg',
                        width: 12,
                        height: 12,
                        colorFilter: tint,
                      ),
                    if (hasIconAcademy && hasIconScreen)
                      const SizedBox(width: AppSpacing.gapContentsXs),
                    if (hasIconScreen)
                      SvgPicture.asset(
                        'assets/app/venue/venueSymbolScreenNor.svg',
                        width: 12,
                        height: 13.1,
                        colorFilter: tint,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 요일 — regular/h8 14/20 contents/tertiary 가운데
class _Weekday extends StatelessWidget {
  const _Weekday(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: AppTypography.regularH8.copyWith(
        color: AppColors.contentsTertiary,
      ),
    ),
  );
}

/// calendarDayBooking — 폭 42 · 요일(Figma weekend) → 간격 gap/contents/3xl 16 → calendarNumber
class AppCalendarDayBooking extends StatelessWidget {
  const AppCalendarDayBooking({
    super.key,
    this.weekend = '월',
    this.number = 4,
    this.state = AppCalendarState.default_,
    this.dot1 = false,
    this.dot2 = false,
    this.onTap,
  });

  final String weekend;
  final int number;
  final AppCalendarState state;
  final bool dot1;
  final bool dot2;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 42,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Weekday(weekend),
          const SizedBox(height: AppSpacing.gapContents3xl),
          AppCalendarNumber(
            number: number,
            state: state,
            dot1: dot1,
            dot2: dot2,
            onTap: onTap,
            semanticsLabel: '$weekend요일 $number일',
          ),
        ],
      ),
    );
  }
}

/// calendarWeek 의 날 하나
class AppCalendarWeekDay {
  const AppCalendarWeekDay({
    required this.weekend,
    required this.number,
    this.state = AppCalendarState.default_,
    this.dot1 = false,
    this.dot2 = false,
  });

  final String weekend;
  final int number;
  final AppCalendarState state;
  final bool dot1;
  final bool dot2;
}

/// calendarWeek — calendarDayBooking 이 간격 gap/contents/sm 4 로 이어진다. 7개 뒤는 Figma addSlot(가로 스크롤)
class AppCalendarWeek extends StatelessWidget {
  const AppCalendarWeek({
    super.key,
    required this.days,
    this.onSelect,
    this.padding = EdgeInsets.zero,
  });

  final List<AppCalendarWeekDay> days;
  final ValueChanged<int>? onSelect;

  /// 스크롤 안쪽 여백 — 화면 좌우 18 등 (개발 추가)
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: padding,
      child: Row(
        children: [
          for (var i = 0; i < days.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.gapContentsSm),
            AppCalendarDayBooking(
              weekend: days[i].weekend,
              number: days[i].number,
              state: days[i].state,
              dot1: days[i].dot1,
              dot2: days[i].dot2,
              onTap: onSelect == null ? null : () => onSelect!(i),
            ),
          ],
        ],
      ),
    );
  }
}

/// 그 달 1일 앞 빈 칸 수와 날 수
({int lead, int days}) appMonthGrid(int year, int month) => (
  lead: DateTime(year, month, 1).weekday % 7,
  days: DateTime(year, month + 1, 0).day,
);

/// 7열 표 — 칸은 같은 폭(Expanded) · 열 간격 [gapX] · 줄 간격 [gapY]. 앞은 요일 줄
Widget _monthTable({
  required int lead,
  required int days,
  required double gapX,
  required double gapY,
  required Widget Function(int day) cell,
}) {
  Widget row(List<Widget> xs) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (var i = 0; i < 7; i++) ...[
        if (i > 0) SizedBox(width: gapX),
        Expanded(
          child: Center(child: i < xs.length ? xs[i] : const SizedBox()),
        ),
      ],
    ],
  );
  final cells = <Widget>[
    for (var i = 0; i < lead; i++) const SizedBox(),
    for (var d = 1; d <= days; d++) cell(d),
  ];
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      row([for (final w in appWeekdays) _Weekday(w)]),
      for (var r = 0; r * 7 < cells.length; r++) ...[
        SizedBox(height: gapY),
        row(cells.sublist(r * 7, (r * 7 + 7).clamp(0, cells.length))),
      ],
    ],
  );
}

/// 날마다 Rest 점
class AppCalendarDots {
  const AppCalendarDots({this.dot1 = false, this.dot2 = false});

  final bool dot1;
  final bool dot2;
}

/// Month / 이용권 예약 (개발 추가) — 요일 줄 → 16 → 날 7열(42 · 간격 4) · 줄 간격 16. 시안 폭 318
class AppCalendarMonthBooking extends StatelessWidget {
  const AppCalendarMonthBooking({
    super.key,
    required this.year,
    required this.month,
    this.selected,
    this.today,
    this.disabledBefore,
    this.disabledDays = const [],
    this.dots = const {},
    this.onSelect,
  });

  final int year;

  /// 1 ~ 12
  final int month;
  final int? selected;
  final int? today;

  /// 이 날 앞은 Disabled (비우면 today)
  final int? disabledBefore;

  /// 고를 수 없는 날 — 쉬는 날 등
  final List<int> disabledDays;
  final Map<int, AppCalendarDots> dots;
  final ValueChanged<int>? onSelect;

  @override
  Widget build(BuildContext context) {
    final g = appMonthGrid(year, month);
    final cut = disabledBefore ?? today ?? 0;
    return _monthTable(
      lead: g.lead,
      days: g.days,
      gapX: AppSpacing.gapContentsSm,
      gapY: AppSpacing.gapContents3xl,
      cell: (d) {
        final state = d < cut || disabledDays.contains(d)
            ? AppCalendarState.disabled
            : d == selected
            ? AppCalendarState.selected
            : d == today
            ? AppCalendarState.today
            : AppCalendarState.default_;
        return AppCalendarNumber(
          number: d,
          state: state,
          dot1: dots[d]?.dot1 ?? false,
          dot2: dots[d]?.dot2 ?? false,
          semanticsLabel: '$month월 $d일${d == today ? ' 오늘' : ''}',
          onTap: onSelect == null ? null : () => onSelect!(d),
        );
      },
    );
  }
}

/// 날마다 이용 · 예약
class AppCalendarRecord {
  const AppCalendarRecord({
    this.academy = false,
    this.screen = false,
    this.upcoming = false,
  });

  final bool academy;
  final bool screen;

  /// 다가올 예약이면 true — 아이콘 brand
  final bool upcoming;
}

/// Month / 예약 내역 (개발 추가) — 화면 폭(시안 360) · 좌우 6 · 7열 같은 폭 · 열 간격 10 · 요일 → 12 → 날 · 줄 간격 12
class AppCalendarMonthHistory extends StatelessWidget {
  const AppCalendarMonthHistory({
    super.key,
    required this.year,
    required this.month,
    this.selected,
    this.today,
    this.records = const {},
    this.onSelect,
  });

  final int year;
  final int month;
  final int? selected;
  final int? today;
  final Map<int, AppCalendarRecord> records;
  final ValueChanged<int>? onSelect;

  @override
  Widget build(BuildContext context) {
    final g = appMonthGrid(year, month);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingContents2xs,
      ),
      child: _monthTable(
        lead: g.lead,
        days: g.days,
        gapX: AppSpacing.gapContentsXl,
        gapY: AppSpacing.gapContents2xl,
        cell: (d) {
          final r = records[d] ?? const AppCalendarRecord();
          final has = r.academy || r.screen;
          return AppCalendarDayHistory(
            number: d,
            usageStatus: r.upcoming
                ? AppCalendarUsage.upcoming
                : AppCalendarUsage.history,
            hasIconAcademy: r.academy,
            hasIconScreen: r.screen,
            selected: d == selected,
            today: d == today,
            semanticsLabel:
                '$month월 $d일${has ? (r.upcoming ? ' 예약 있음' : ' 이용 내역 있음') : ''}',
            onTap: onSelect == null ? null : () => onSelect!(d),
          );
        },
      ),
    );
  }
}
