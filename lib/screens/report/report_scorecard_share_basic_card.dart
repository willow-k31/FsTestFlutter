import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../components/scorecard/app_scorecard.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_scorecard_share_score_row.dart';
import 'report_scorecard_share_assets.dart';
import 'report_scorecard_share_style.dart';

/// 기본형 카드 전반 · 후반 한 묶음 — HOLE · PAR · (SCORE · PUTT | Match)
class ReportScorecardShareHalfData {
  const ReportScorecardShareHalfData({
    required this.holeList,
    required this.parList,
    required this.parTotalText,
    this.holeTitleText = 'HOLE',
    this.holeTotalText = 'T',
    this.parTitleText = 'PAR',
    this.scoreTitleText = 'SCORE',
    this.scoreList,
    this.scoreTotalText = '',
    this.puttTitleText = 'PUTT',
    this.puttList = const [],
    this.puttTotalText = '',
    this.matchTitleText = 'Match',
    this.matchList,
    this.matchTotal,
  });

  /// HOLE 줄 '1' ~ '9' · 합계 칸 'T'
  final String holeTitleText;
  final List<String> holeList;
  final String holeTotalText;

  /// PAR 줄
  final String parTitleText;
  final List<String> parList;
  final String parTotalText;

  /// 스트로크 — SCORE 줄 (셀 모양은 허브 AppScoreState). null 이면 SCORE · PUTT 줄 없음
  final String scoreTitleText;
  final List<AppScoreEntry>? scoreList;
  final String scoreTotalText;

  /// 스트로크 — PUTT 줄
  final String puttTitleText;
  final List<String> puttList;
  final String puttTotalText;

  /// 팀 매치 — Match 줄 (허브 AppMatchState). null 이면 줄 없음
  final String matchTitleText;
  final List<AppMatchEntry>? matchList;
  final AppMatchEntry? matchTotal;
}

/// 기본형 카드 데이터 (Figma 02.0.CategoryHome_Report_Scorecard_share › 기본형)
class ReportScorecardShareBasicCardData {
  const ReportScorecardShareBasicCardData({
    required this.nameText,
    required this.courseText,
    required this.scoreText,
    required this.dateText,
    required this.halfList,
    this.isIncomplete = false,
  });

  /// '나는쏘니야' · 'Team EPIC'
  final String nameText;

  /// '비에이비스타-몬티/벨라'
  final String courseText;

  /// '99' · '2UP'
  final String scoreText;

  /// 아래 띠 날짜 '2024.07.19'
  final String dateText;

  /// 전반 · 후반
  final List<ReportScorecardShareHalfData> halfList;

  /// 미완주 — 점수를 contents/tertiary 로 (Figma share_incomplete)
  final bool isIncomplete;
}

/// 기본형 카드 — surface/primary · 테두리 0.5 border/primary · radius/xl 16 · 그림자(토큰 대기).
/// 프로필(위 24 · 좌우 18) → 12 → 점수 줄 → 12 → 로고 · 날짜 띠 48 (gray/700)
class ReportScorecardShareBasicCard extends StatelessWidget {
  const ReportScorecardShareBasicCard({super.key, required this.data});

  final ReportScorecardShareBasicCardData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surfacePrimary,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: ReportScorecardShareStyle.basicCardShadow,
      ),
      // 테두리는 시안처럼 안쪽 선(자리 차지 없음) — decoration 에 두면 안이 0.5 밀려 줄 구분선이 흐려짐
      foregroundDecoration: BoxDecoration(
        border: Border.all(
          color: AppColors.borderPrimary,
          width: AppStroke.thin,
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.gapContents2xl,
        children: [
          _Profile(data: data),
          Column(
            children: [
              for (var i = 0; i < data.halfList.length; i++) ...[
                // 시안(11-18): 전반 · 후반 경계는 border/secondary
                if (i > 0) const AppScorecardDivider(strong: true),
                ..._rows(data.halfList[i]),
              ],
            ],
          ),
          _Footer(dateText: data.dateText),
        ],
      ),
    );
  }

  /// HOLE → PAR → SCORE → PUTT (팀은 Match) — 줄 사이 dividerDefault
  List<Widget> _rows(ReportScorecardShareHalfData half) {
    final rows = <Widget>[
      ReportScorecardShareScoreRow(
        titleText: half.holeTitleText,
        isLabel: true,
        cells: [
          for (final v in half.holeList) AppScorecardCell(scoreNum: v),
          AppScorecardCell(scoreNum: half.holeTotalText),
        ],
      ),
      ReportScorecardShareScoreRow(
        titleText: half.parTitleText,
        cells: [
          for (final v in half.parList) AppScorecardCell(scoreNum: v),
          AppScorecardCell(scoreNum: half.parTotalText),
        ],
      ),
      if (half.scoreList != null) ...[
        ReportScorecardShareScoreRow(
          titleText: half.scoreTitleText,
          cells: [
            for (final s in half.scoreList!)
              AppScorecardCell(state: s.state, scoreNum: s.scoreNum),
            AppScorecardCell(
              state: AppScoreState.scoreB,
              scoreNum: half.scoreTotalText,
            ),
          ],
        ),
        ReportScorecardShareScoreRow(
          titleText: half.puttTitleText,
          cells: [
            for (final v in half.puttList) AppScorecardCell(scoreNum: v),
            _PuttTotal(text: half.puttTotalText),
          ],
        ),
      ],
      if (half.matchList != null)
        ReportScorecardShareScoreRow(
          titleText: half.matchTitleText,
          cells: [
            for (final m in half.matchList!)
              AppScorecardMatchCell(state: m.state, scoreNum: m.scoreNum),
            if (half.matchTotal != null) _MatchTotal(entry: half.matchTotal!),
          ],
        ),
    ];
    return [
      for (var i = 0; i < rows.length; i++) ...[
        if (i > 0) const AppScorecardDivider(),
        rows[i],
      ],
    ];
  }
}

/// Match 합계 칸 — 허브 AppScorecardMatchCell 은 20 폭 안에서 '7DN' 이 잘려서
/// 칸 20 은 두고 글자만 양옆으로 넘치게 그린다 (시안처럼 가운데). 색은 허브 셀과 같은 score/*
class _MatchTotal extends StatelessWidget {
  const _MatchTotal({required this.entry});

  final AppMatchEntry entry;

  @override
  Widget build(BuildContext context) {
    final color = switch (entry.state) {
      AppMatchState.dn || AppMatchState.scoreDN => AppColors.scoreDown,
      AppMatchState.up || AppMatchState.scoreUP => AppColors.scoreUp,
      AppMatchState.as_ || AppMatchState.scoreAS => AppColors.scoreAllSquare,
    };
    return SizedBox(
      width: AppSize.iconXs,
      height: AppSize.iconXs,
      child: OverflowBox(
        maxWidth: double.infinity,
        child: Text(
          entry.scoreNum,
          maxLines: 1,
          softWrap: false,
          style: AppTypography.boldC0.copyWith(color: color),
        ),
      ),
    );
  }
}

/// PUTT 합계 칸 — 시안(11-18): bold/c0 contents/secondary (허브 AppScorecardPutt 합계와 같은 모양).
/// 허브 AppScorecardCell 에는 이 조합이 없어 20 칸(위 1)을 같게 그림
class _PuttTotal extends StatelessWidget {
  const _PuttTotal({required this.text});

  final String text;

  // 토큰 대기: 셀 위 1 (Figma s-1)
  static const _cellTop = 1.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSize.iconXs,
      height: AppSize.iconXs,
      padding: const EdgeInsets.only(top: _cellTop),
      alignment: Alignment.center,
      child: Text(
        text,
        maxLines: 1,
        softWrap: false,
        style: AppTypography.boldC0L12.copyWith(
          color: AppColors.contentsSecondary,
        ),
      ),
    );
  }
}

/// 프로필 — 이름 bold/h4 + 6 + 코스 medium/h7 contents/secondary ↔ 10 ↔ 점수 bold/s2
class _Profile extends StatelessWidget {
  const _Profile({required this.data});

  final ReportScorecardShareBasicCardData data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.paddingGlobal,
        AppSpacing.paddingContents3xl,
        AppSpacing.paddingGlobal,
        0,
      ),
      child: Row(
        spacing: AppSpacing.gapContentsXl,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.gapContentsMd,
              children: [
                Text(
                  data.nameText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.boldH4.copyWith(
                    color: AppColors.contentsPrimary,
                  ),
                ),
                Text(
                  data.courseText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.mediumH7.copyWith(
                    color: AppColors.contentsSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            data.scoreText,
            style: AppTypography.boldS2.copyWith(
              color: data.isIncomplete
                  ? AppColors.contentsTertiary
                  : AppColors.contentsPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

/// 아래 띠 48 — gray/700 (토큰 대기) · 좌우 18 · 로고 132×16 칸 ↔ 날짜 medium/h7 흰색 오른쪽
class _Footer extends StatelessWidget {
  const _Footer({required this.dateText});

  final String dateText;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ReportScorecardShareStyle.basicFooterHeight,
      color: ReportScorecardShareStyle.basicFooterColor,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.paddingGlobal),
      child: Row(
        children: [
          SizedBox(
            width: ReportScorecardShareStyle.basicLogoBoxWidth,
            height: AppSize.icon3xs,
            child: Padding(
              // 로고 칸 안쪽 여백 2 (Figma bi/logo 132×16 안 122×12)
              padding: const EdgeInsets.all(AppSpacing.paddingContents4xs),
              child: Align(
                alignment: Alignment.centerLeft,
                child: SvgPicture.asset(
                  ReportScorecardShareAssets.biLogo,
                  height: AppSize.icon4xs,
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              dateText,
              textAlign: TextAlign.right,
              style: AppTypography.mediumH7.copyWith(
                color: AppColors.contentsWhite,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
