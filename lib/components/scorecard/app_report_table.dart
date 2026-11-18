import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 리포트 표 — Figma R&D Scorecard 페이지 · Section 2.
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
///
/// - Report/shotTableHeader (3527:7861) · Report/shotTableRow (3527:7875) — scrollable scroll | fill
/// - Report/roundTableHeader (3527:7836) · Report/roundTableRow (3527:7841) — state Default | Pending
/// - 표 조합 · 구분선 · scrollHorizon — APP Interaction R&D 스코어카드 상세(1177:56713) ShotTable

/// mid/c1 12/18 contents/secondary — 표 머리
final _head = AppTypography.mediumC1.copyWith(
  color: AppColors.contentsSecondary,
);

/// mid/h7 14 · 줄 높이 100% — 표 본문
final _body = AppTypography.mediumH7L14.copyWith(
  color: AppColors.contentsPrimary,
);

Widget _cellText(String text, TextStyle style, {bool ellipsis = false}) => Text(
  text,
  maxLines: 1,
  softWrap: false,
  overflow: ellipsis ? TextOverflow.ellipsis : TextOverflow.clip,
  textAlign: TextAlign.center,
  style: style,
);

/// 값 + 단위 — bold/h6 14/20 + reg/h8 14/20, 간격 gap/contents/value-text 1
class AppValueUnit extends StatelessWidget {
  const AppValueUnit({super.key, required this.value, required this.unit});

  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          maxLines: 1,
          softWrap: false,
          style: AppTypography.boldH6.copyWith(
            color: AppColors.contentsPrimary,
          ),
        ),
        const SizedBox(width: 1),
        Text(
          unit,
          maxLines: 1,
          softWrap: false,
          style: AppTypography.regularH8.copyWith(
            color: AppColors.contentsPrimary,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 샷
// ─────────────────────────────────────────────

/// Figma scrollable — scroll(플레이어 열 포함, 가로 스크롤) · fill(4열, 폭 채움)
enum AppShotTableScrollable { scroll, fill }

/// Report/shotTableHeader — 높이 46 · 열 사이 gap/contents/lg 8.
/// 클럽 60(왼쪽 34 띄움) · 구질(fill 은 남는 폭, scroll 은 100) · 비거리 70 · 안착지점 70 · 플레이어 100(scroll)
/// Figma scroll 머리의 구질 칸은 94 인데 줄은 100 이라, 열이 맞도록 100 으로 맞췄다
class AppShotTableHeader extends StatelessWidget {
  const AppShotTableHeader({
    super.key,
    this.scrollable = AppShotTableScrollable.scroll,
  });

  final AppShotTableScrollable scrollable;

  @override
  Widget build(BuildContext context) {
    final fill = scrollable == AppShotTableScrollable.fill;
    return SizedBox(
      height: 46,
      child: Row(
        mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
        children: [
          SizedBox(
            width: 60,
            child: Padding(
              padding: const EdgeInsets.only(left: 34),
              child: Center(child: _cellText('클럽', _head)),
            ),
          ),
          const SizedBox(width: AppSpacing.gapContentsLg),
          if (fill)
            Expanded(child: _cellText('구질', _head))
          else
            SizedBox(width: 100, child: _cellText('구질', _head)),
          const SizedBox(width: AppSpacing.gapContentsLg),
          SizedBox(width: 70, child: _cellText('비거리', _head)),
          const SizedBox(width: AppSpacing.gapContentsLg),
          SizedBox(width: 70, child: _cellText('안착지점', _head)),
          if (!fill) ...[
            const SizedBox(width: AppSpacing.gapContentsLg),
            SizedBox(width: 100, child: _cellText('플레이어', _head)),
          ],
        ],
      ),
    );
  }
}

/// 샷 한 줄 값
typedef AppShotRowData = ({
  String order,
  String club,
  String ballFlight,
  String distance,
  String distanceUnit,
  String landing,
  String player,
});

/// Report/shotTableRow — 높이 46. 클럽 칸은 순서 26 + 8 + 클럽 가운데
class AppShotTableRow extends StatelessWidget {
  const AppShotTableRow({
    super.key,
    this.scrollable = AppShotTableScrollable.scroll,
    this.order = '1st',
    this.club = 'DR',
    this.ballFlight = 'Straight',
    this.distance = '250.9',
    this.distanceUnit = 'yd',
    this.landing = 'Fairway',
    this.player = 'Kris',
  });

  final AppShotTableScrollable scrollable;

  /// 샷 순서 — "1st" (mid/c1 contents/secondary)
  final String order;
  final String club;
  final String ballFlight;
  final String distance;
  final String distanceUnit;
  final String landing;

  /// 플레이어 (scroll) — 넘치면 말줄임
  final String player;

  @override
  Widget build(BuildContext context) {
    final fill = scrollable == AppShotTableScrollable.fill;
    return SizedBox(
      height: 46,
      child: Row(
        mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
        children: [
          SizedBox(
            width: 60,
            child: Row(
              children: [
                SizedBox(
                  width: 26,
                  child: Text(
                    order,
                    maxLines: 1,
                    softWrap: false,
                    style: AppTypography.mediumC1.copyWith(
                      color: AppColors.contentsSecondary,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.gapContentsLg),
                Expanded(child: _cellText(club, _body)),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.gapContentsLg),
          if (fill)
            Expanded(child: _cellText(ballFlight, _body))
          else
            SizedBox(width: 100, child: _cellText(ballFlight, _body)),
          const SizedBox(width: AppSpacing.gapContentsLg),
          SizedBox(
            width: 70,
            child: AppValueUnit(value: distance, unit: distanceUnit),
          ),
          const SizedBox(width: AppSpacing.gapContentsLg),
          SizedBox(width: 70, child: _cellText(landing, _body)),
          if (!fill) ...[
            const SizedBox(width: AppSpacing.gapContentsLg),
            SizedBox(
              width: 100,
              child: _cellText(player, _body, ellipsis: true),
            ),
          ],
        ],
      ),
    );
  }
}

/// scrollHorizon — 가로 스크롤 위치 표시. 높이 4 · radius 8, 바탕 border/primary · 손잡이 contents/primary.
/// 손잡이 폭은 보이는 비율, 위치는 스크롤한 만큼 (개발 추가 — Figma 는 front 등 고정 변형)
class AppScrollIndicator extends StatelessWidget {
  const AppScrollIndicator({
    super.key,
    required this.ratio,
    required this.progress,
  });

  final double ratio;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final r = ratio.clamp(0.0, 1.0);
    final p = progress.clamp(0.0, 1.0);
    return LayoutBuilder(
      builder: (context, c) => Container(
        height: 4,
        decoration: BoxDecoration(
          color: AppColors.borderPrimary,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Stack(
          children: [
            Positioned(
              left: (1 - r) * p * c.maxWidth,
              top: 0,
              bottom: 0,
              width: r * c.maxWidth,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.contentsPrimary,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 샷 표 조합 (개발 추가 — APP Interaction R&D ShotTable 구조).
/// 머리 위 border/tertiary 1 → 머리 → border/primary 1 → (줄 → border/primary 1) 반복. 구분선은 표 폭만큼.
/// fill 은 좌우 18 안에 채우고, scroll 은 좌우 18 을 둔 채 가로로 스크롤하며 아래 20 에 scrollHorizon 을 둔다
class AppShotTable extends StatefulWidget {
  const AppShotTable({
    super.key,
    this.scrollable = AppShotTableScrollable.scroll,
    required this.rows,
  });

  final AppShotTableScrollable scrollable;
  final List<AppShotRowData> rows;

  @override
  State<AppShotTable> createState() => _AppShotTableState();
}

class _AppShotTableState extends State<AppShotTable> {
  final _scroll = ScrollController();
  double _ratio = 1;
  double _progress = 0;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_measure);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  @override
  void didUpdateWidget(AppShotTable old) {
    super.didUpdateWidget(old);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _measure() {
    if (!_scroll.hasClients || !mounted) return;
    final pos = _scroll.position;
    final total = pos.viewportDimension + pos.maxScrollExtent;
    final ratio = total > 0 ? pos.viewportDimension / total : 1.0;
    final progress = pos.maxScrollExtent > 0
        ? pos.pixels / pos.maxScrollExtent
        : 0.0;
    if (ratio != _ratio || progress != _progress) {
      setState(() {
        _ratio = ratio;
        _progress = progress;
      });
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Widget _line(Color c) => Container(height: 1, color: c);

  @override
  Widget build(BuildContext context) {
    final fill = widget.scrollable == AppShotTableScrollable.fill;
    final table = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _line(AppColors.borderTertiary),
        AppShotTableHeader(scrollable: widget.scrollable),
        _line(AppColors.borderPrimary),
        for (final r in widget.rows) ...[
          AppShotTableRow(
            scrollable: widget.scrollable,
            order: r.order,
            club: r.club,
            ballFlight: r.ballFlight,
            distance: r.distance,
            distanceUnit: r.distanceUnit,
            landing: r.landing,
            player: r.player,
          ),
          _line(AppColors.borderPrimary),
        ],
      ],
    );
    if (fill) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingGlobal,
        ),
        child: table,
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NotificationListener<ScrollMetricsNotification>(
          onNotification: (_) {
            _measure();
            return false;
          },
          child: SingleChildScrollView(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.paddingGlobal,
            ),
            child: IntrinsicWidth(child: table),
          ),
        ),
        if (_ratio < 1)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.paddingGlobal,
              AppSpacing.paddingContainerSm,
              AppSpacing.paddingGlobal,
              0,
            ),
            child: AppScrollIndicator(ratio: _ratio, progress: _progress),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 라운드
// ─────────────────────────────────────────────

/// Report/roundTableHeader — 높이 46 · 간격 8. 빈칸 94 · 나 · 등급평균(남는 폭 나눔) · 평가 50
class AppRoundTableHeader extends StatelessWidget {
  const AppRoundTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // 라이브러리 시안 변경(11-18): 높이 46 → 40 (이 패키지 사본만 — 허브 반영 요청)
      height: 40,
      child: Row(
        children: [
          const SizedBox(width: 94),
          const SizedBox(width: AppSpacing.gapContentsLg),
          Expanded(child: _cellText('나', _head)),
          const SizedBox(width: AppSpacing.gapContentsLg),
          Expanded(child: _cellText('등급평균', _head)),
          const SizedBox(width: AppSpacing.gapContentsLg),
          SizedBox(width: 50, child: _cellText('평가', _head)),
        ],
      ),
    );
  }
}

/// Figma state Default | Pending(등급평균 집계중 · 평가 없음)
enum AppRoundTableRowState { default_, pending }

/// Report/roundTableRow — 높이 46 · 위 4 · 간격 8. 항목 94 mid/h7 14 contents/secondary →
/// 나 · 등급평균 값+단위(bold/h6 + reg/h8) → 평가 50 에 등급 아이콘 22.
/// Pending 은 등급평균 자리에 "집계중"(mid/h7 contents/secondary), 평가는 비운다
class AppRoundTableRow extends StatelessWidget {
  const AppRoundTableRow({
    super.key,
    this.state = AppRoundTableRowState.default_,
    this.textLabel = 'Label',
    this.userValue = '0.0',
    this.userUnit = 'm',
    this.avgValue = '0.0',
    this.avgUnit = 'm',
    this.grade,
  });

  final AppRoundTableRowState state;
  final String textLabel;
  final String userValue;
  final String userUnit;
  final String avgValue;
  final String avgUnit;

  /// 평가 아이콘 22 — 기본 등급 S (Figma flGrade level_S)
  final Widget? grade;

  @override
  Widget build(BuildContext context) {
    final pending = state == AppRoundTableRowState.pending;
    return Container(
      height: 46,
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          SizedBox(
            width: 94,
            child: Text(
              textLabel,
              maxLines: 1,
              softWrap: false,
              style: AppTypography.mediumH7L14.copyWith(
                color: AppColors.contentsSecondary,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.gapContentsLg),
          Expanded(
            child: AppValueUnit(value: userValue, unit: userUnit),
          ),
          const SizedBox(width: AppSpacing.gapContentsLg),
          Expanded(
            child: pending
                ? _cellText(
                    '집계중',
                    AppTypography.mediumH7L14.copyWith(
                      color: AppColors.contentsSecondary,
                    ),
                  )
                : AppValueUnit(value: avgValue, unit: avgUnit),
          ),
          const SizedBox(width: AppSpacing.gapContentsLg),
          SizedBox(
            width: 50,
            height: 24,
            child: Center(
              child: pending
                  ? null
                  : grade ??
                        SvgPicture.asset(
                          'assets/app/scorecard/gradeS.svg',
                          width: 22,
                          height: 22,
                        ),
            ),
          ),
        ],
      ),
    );
  }
}
