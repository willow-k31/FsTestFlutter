import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'contents/report_scorecard_share_card_parts.dart';
import 'report_scorecard_share_card.dart';
import 'report_scorecard_share_style.dart';

/// 공유 카드 사진 위 내용 — 레이아웃마다 딤 · 글자 자리가 다르다 (Figma 템플릿 A~F)
class ReportScorecardShareCardBody extends StatelessWidget {
  const ReportScorecardShareCardBody({super.key, required this.data});

  final ReportScorecardShareCardData data;

  @override
  Widget build(BuildContext context) {
    return switch (data.layout) {
      ReportScorecardShareLayout.a => _LayoutA(data: data),
      ReportScorecardShareLayout.b => _LayoutStrip(data: data, isBrand: true),
      ReportScorecardShareLayout.c => _LayoutC(data: data),
      ReportScorecardShareLayout.d => _LayoutStrip(data: data, isBrand: false),
      ReportScorecardShareLayout.e => _LayoutE(data: data),
      ReportScorecardShareLayout.f => _LayoutF(data: data),
    };
  }
}

/// 사진 전체를 덮는 딤 — multiply 는 D · F (곱하기 섞기)
class _Dim extends StatelessWidget {
  const _Dim(this.gradient, {this.isMultiply = false});

  final Gradient gradient;
  final bool isMultiply;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: gradient,
          backgroundBlendMode: isMultiply ? BlendMode.multiply : null,
        ),
      ),
    );
  }
}

/// A — 딤 A · 아래 반투명 상자(transparent/report-card01, radius/md, 좌우 10 · 아래 14)
/// 이름 bold/h2 + 4 + 코스 regular/h8 ↔ 10 ↔ 점수 bold/s2
class _LayoutA extends StatelessWidget {
  const _LayoutA({required this.data});

  final ReportScorecardShareCardData data;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const _Dim(ReportScorecardShareStyle.dimA),
        Positioned(
          left: AppSpacing.paddingContentsSm,
          right: AppSpacing.paddingContentsSm,
          bottom: AppSpacing.paddingCardSm,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.paddingCardMd,
              vertical: AppSpacing.paddingCardSm,
            ),
            decoration: BoxDecoration(
              color: AppColors.transparentReportCard01,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              spacing: AppSpacing.gapContentsXl,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.gapContentsSm,
                    children: [
                      Text(
                        data.nameText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: shareWhite(AppTypography.boldH2),
                      ),
                      Text(
                        data.courseText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: shareWhite(AppTypography.regularH8),
                      ),
                    ],
                  ),
                ),
                Text(data.scoreText, style: shareWhite(AppTypography.boldS2)),
              ],
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ReportScorecardShareHeader(dateText: data.dateText),
        ),
      ],
    );
  }
}

/// B · D — 아래 18홀 띠 + 그 위 점수 · 이름 줄.
/// B: 딤 B · 초록 띠 · 점수 왼쪽(24) · 이름 · 코스 오른쪽 정렬(오른쪽 20) · 띠 위 12
/// D: 딤 곱하기 · 검정 띠 · 이름 · 코스 왼쪽(18) · 점수 오른쪽(18) · 띠 위 10
class _LayoutStrip extends StatelessWidget {
  const _LayoutStrip({required this.data, required this.isBrand});

  final ReportScorecardShareCardData data;
  final bool isBrand;

  @override
  Widget build(BuildContext context) {
    final score = Text(data.scoreText, style: shareWhite(AppTypography.boldS2));
    final player = Padding(
      // 이름 묶음 아래는 점수 아래보다 10 위 (시안 위치)
      padding: const EdgeInsets.only(bottom: AppSpacing.paddingContentsSm),
      child: Column(
        crossAxisAlignment: isBrand
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        spacing: AppSpacing.gapContentsSm,
        children: [
          Text(
            data.nameText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: shareWhite(AppTypography.boldH4),
          ),
          Text(
            data.courseText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: shareWhite(AppTypography.mediumH7),
          ),
        ],
      ),
    );
    return Stack(
      children: [
        _Dim(
          isBrand
              ? ReportScorecardShareStyle.dimB
              : ReportScorecardShareStyle.dimMultiply,
          isMultiply: !isBrand,
        ),
        Positioned.fill(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: isBrand
                      ? AppSpacing.paddingContents3xl
                      : AppSpacing.paddingGlobal,
                  right: isBrand
                      ? AppSpacing.paddingCardXl
                      : AppSpacing.paddingGlobal,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: AppSpacing.gapContentsXl,
                  children: isBrand
                      ? [score, Expanded(child: player)]
                      : [Expanded(child: player), score],
                ),
              ),
              SizedBox(
                height: isBrand
                    ? AppSpacing.paddingCardXs
                    : AppSpacing.paddingContentsSm,
              ),
              ReportScorecardShareHoleStrip(
                tone: isBrand
                    ? ReportScorecardShareStripTone.brand
                    : ReportScorecardShareStripTone.dark,
                outList: data.outList,
                outTotalText: data.outTotalText,
                inList: data.inList,
                inTotalText: data.inTotalText,
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ReportScorecardShareHeader(dateText: data.dateText),
        ),
      ],
    );
  }
}

/// C — 딤 C · 오른쪽 세로 판(두 열 + 합계 + 점수) · 왼쪽 위 코스 bold/h4 + 날짜 medium/h7 ·
/// 왼쪽 아래 로고 (왼쪽 20 · 아래 20)
class _LayoutC extends StatelessWidget {
  const _LayoutC({required this.data});

  final ReportScorecardShareCardData data;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const _Dim(ReportScorecardShareStyle.dimC),
        Positioned.fill(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.paddingGlobal,
                        AppSpacing.paddingGlobal,
                        AppSpacing.paddingContentsSm,
                        0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: AppSpacing.gapContentsSm,
                        children: [
                          Text(
                            data.courseText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: shareWhite(AppTypography.boldH4),
                          ),
                          Text(
                            data.dateText,
                            style: shareWhite(AppTypography.mediumH7),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    const Padding(
                      padding: EdgeInsets.all(AppSpacing.paddingCardXl),
                      child: ReportScorecardShareLogo(),
                    ),
                  ],
                ),
              ),
              ReportScorecardShareSidePanel(
                scoreText: data.scoreText,
                outList: data.outList,
                outTotalText: data.outTotalText,
                inList: data.inList,
                inTotalText: data.inTotalText,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// E — 딤 없음 · 아래 전체 폭 반투명 띠(transparent/report-card01, 안쪽 16)
/// 이름 bold/h2 + 6 + 코스 medium/h7 ↔ 10 ↔ 점수 bold/s1 + 8 + 날짜 medium/c1 contents/muted · 위는 로고만
class _LayoutE extends StatelessWidget {
  const _LayoutE({required this.data});

  final ReportScorecardShareCardData data;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.paddingCardMd),
            color: AppColors.transparentReportCard01,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                        style: shareWhite(AppTypography.boldH2),
                      ),
                      Text(
                        data.courseText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: shareWhite(AppTypography.mediumH7),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: AppSpacing.gapContentsLg,
                  children: [
                    Text(
                      data.scoreText,
                      style: shareWhite(AppTypography.boldS1),
                    ),
                    Text(
                      data.dateText,
                      style: AppTypography.mediumC1.copyWith(
                        color: AppColors.contentsMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ReportScorecardShareHeader(),
        ),
      ],
    );
  }
}

/// F — 딤 곱하기 · 아래 반투명 상자(transparent/report-card02, radius/md, 좌우 · 아래 10)
/// 위 12 · 좌우 12: 이름 bold/h4 ↔ 코스 medium/c1 → 10 → 점수 bold/s2 + 10 + 두 줄 홀 값
class _LayoutF extends StatelessWidget {
  const _LayoutF({required this.data});

  final ReportScorecardShareCardData data;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const _Dim(ReportScorecardShareStyle.dimMultiply, isMultiply: true),
        Positioned(
          left: AppSpacing.paddingContentsSm,
          right: AppSpacing.paddingContentsSm,
          bottom: AppSpacing.paddingContentsSm,
          child: Container(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.paddingContentsMd,
              AppSpacing.paddingCard2xs,
              AppSpacing.paddingContentsMd,
              0,
            ),
            decoration: BoxDecoration(
              color: AppColors.transparentReportCard02,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Column(
              spacing: AppSpacing.gapContentsXl,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        data.nameText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: shareWhite(AppTypography.boldH4),
                      ),
                    ),
                    Text(
                      data.courseText,
                      style: shareWhite(AppTypography.mediumC1),
                    ),
                  ],
                ),
                Row(
                  spacing: AppSpacing.gapContentsXl,
                  children: [
                    Text(
                      data.scoreText,
                      style: shareWhite(AppTypography.boldS2),
                    ),
                    Expanded(
                      child: ReportScorecardShareHoleRows(
                        outList: data.outList,
                        outTotalText: data.outTotalText,
                        inList: data.inList,
                        inTotalText: data.inTotalText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ReportScorecardShareHeader(dateText: data.dateText),
        ),
      ],
    );
  }
}
