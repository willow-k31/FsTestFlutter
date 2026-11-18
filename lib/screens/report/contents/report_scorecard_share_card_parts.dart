import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../theme/app_tokens.dart';
import '../report_scorecard_share_assets.dart';
import '../report_scorecard_share_style.dart';

/// 사진 위 흰 글자 — 시안에 글자 그림자 없음 (shadow/text-image 연결 안 됨)
TextStyle shareWhite(TextStyle style) =>
    style.copyWith(color: AppColors.contentsWhite);

/// FRIENDS SCREEN 로고 (Figma bi/logo 122×12, 흰색)
class ReportScorecardShareLogo extends StatelessWidget {
  const ReportScorecardShareLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      ReportScorecardShareAssets.biLogo,
      height: AppSize.icon4xs,
    );
  }
}

/// 카드 위 띠 — 안쪽 padding/card/xl 20 · 로고 ↔ 날짜 양끝 (Figma top · Header)
/// 날짜가 없으면(E) 로고만, 높이는 날짜 줄 높이 그대로
class ReportScorecardShareHeader extends StatelessWidget {
  const ReportScorecardShareHeader({super.key, this.dateText});

  final String? dateText;

  @override
  Widget build(BuildContext context) {
    const style = AppTypography.boldH6;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.paddingCardXl),
      child: Row(
        children: [
          const ReportScorecardShareLogo(),
          const Spacer(),
          if (dateText != null)
            Text(dateText!, style: shareWhite(style))
          else
            SizedBox(height: style.fontSize! * style.height!),
        ],
      ),
    );
  }
}

/// 띠 모양 — B 브랜드 초록 · D 검정
enum ReportScorecardShareStripTone { brand, dark }

/// 18홀 띠 (B · D) — 안쪽 좌우 padding/card/xs 12 · 위아래 padding/card/2xs 10, 칸 양끝 정렬.
/// 홀 칸 14×12 regular/c3, 전반 · 후반 합계는 20 원 안 bold/c2
class ReportScorecardShareHoleStrip extends StatelessWidget {
  const ReportScorecardShareHoleStrip({
    super.key,
    required this.tone,
    required this.outList,
    required this.outTotalText,
    required this.inList,
    required this.inTotalText,
  });

  final ReportScorecardShareStripTone tone;
  final List<String> outList;
  final String outTotalText;
  final List<String> inList;
  final String inTotalText;

  @override
  Widget build(BuildContext context) {
    final brand = tone == ReportScorecardShareStripTone.brand;
    return ColoredBox(
      color: brand ? AppColors.contentsBrand : AppColors.surfaceInverse,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingCardXs,
          vertical: AppSpacing.paddingCard2xs,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final v in outList) _Hole(text: v),
            _Total(text: outTotalText, brand: brand),
            for (final v in inList) _Hole(text: v),
            _Total(text: inTotalText, brand: brand),
          ],
        ),
      ),
    );
  }
}

class _Hole extends StatelessWidget {
  const _Hole({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ReportScorecardShareStyle.stripHoleWidth,
      height: AppSize.icon4xs,
      child: Center(
        child: Text(
          text,
          maxLines: 1,
          softWrap: false,
          style: shareWhite(AppTypography.regularC3),
        ),
      ),
    );
  }
}

/// 합계 — 칸 20×12 가운데에 원 20 (위아래로 4 씩 넘친다)
/// B: 흰 원 + contents/brand 글자 · D: 테두리 0.5 border/tertiary + 흰 글자
class _Total extends StatelessWidget {
  const _Total({required this.text, required this.brand});

  final String text;
  final bool brand;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSize.iconXs,
      height: AppSize.icon4xs,
      child: OverflowBox(
        maxHeight: AppSize.iconXs,
        child: Container(
          width: AppSize.iconXs,
          height: AppSize.iconXs,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: brand ? AppColors.contentsWhite : null,
            border: brand
                ? null
                : Border.all(
                    color: AppColors.borderTertiary,
                    width: AppStroke.thin,
                  ),
          ),
          child: Text(
            text,
            maxLines: 1,
            softWrap: false,
            style: AppTypography.boldC2.copyWith(
              color: brand ? AppColors.contentsBrand : AppColors.contentsWhite,
            ),
          ),
        ),
      ),
    );
  }
}

/// 오른쪽 세로 판 (C) — transparent/report-card03 · 안쪽 좌우 12 · 위아래 14.
/// 전반 · 후반 두 열(간격 12, 칸 24 · 오른쪽 정렬 medium/c1) → 합계 칩 → 20 아래 점수 bold/s2
class ReportScorecardShareSidePanel extends StatelessWidget {
  const ReportScorecardShareSidePanel({
    super.key,
    required this.scoreText,
    required this.outList,
    required this.outTotalText,
    required this.inList,
    required this.inTotalText,
  });

  final String scoreText;
  final List<String> outList;
  final String outTotalText;
  final List<String> inList;
  final String inTotalText;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.transparentReportCard03,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingCardXs,
          vertical: AppSpacing.paddingCardSm,
        ),
        child: Column(
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.gapContents2xl,
              children: [
                _SideColumn(valueList: outList, totalText: outTotalText),
                _SideColumn(valueList: inList, totalText: inTotalText),
              ],
            ),
            const SizedBox(height: AppSpacing.gapContainerSm),
            Text(scoreText, style: shareWhite(AppTypography.boldS2)),
          ],
        ),
      ),
    );
  }
}

class _SideColumn extends StatelessWidget {
  const _SideColumn({required this.valueList, required this.totalText});

  final List<String> valueList;
  final String totalText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final v in valueList)
          Container(
            width: AppSize.iconMd,
            height: AppSize.iconMd,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.gapContentsSm,
            ),
            alignment: Alignment.centerRight,
            child: Text(
              v,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.visible,
              style: shareWhite(AppTypography.mediumC1),
            ),
          ),
        const SizedBox(height: AppSpacing.gapContents2xl),
        Container(
          height: AppSize.iconMd,
          constraints: const BoxConstraints(minWidth: AppSize.iconMd),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: ReportScorecardShareStyle.sideTotalChip,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: Text(
            totalText,
            maxLines: 1,
            softWrap: false,
            style: shareWhite(AppTypography.boldC0),
          ),
        ),
      ],
    );
  }
}

/// 두 줄 홀 값 (F) — 줄마다 9칸(간격 2, 가운데 medium/c1) + 8 + 합계 bold/h12
class ReportScorecardShareHoleRows extends StatelessWidget {
  const ReportScorecardShareHoleRows({
    super.key,
    required this.outList,
    required this.outTotalText,
    required this.inList,
    required this.inTotalText,
  });

  final List<String> outList;
  final String outTotalText;
  final List<String> inList;
  final String inTotalText;

  Widget _row(List<String> values, String total) => Row(
    spacing: AppSpacing.gapContentsLg,
    children: [
      Expanded(
        child: Row(
          spacing: AppSpacing.gapContentsXs,
          children: [
            for (final v in values)
              Expanded(
                child: Text(
                  v,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.visible,
                  style: shareWhite(AppTypography.mediumC1),
                ),
              ),
          ],
        ),
      ),
      Text(total, style: shareWhite(AppTypography.boldH12)),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [_row(outList, outTotalText), _row(inList, inTotalText)],
    );
  }
}
