import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../components/chips/app_chips.dart';
import '../../theme/app_tokens.dart';
import 'report_scorecard_detail_assets.dart';
import 'report_scorecard_detail_view.dart';

/// Top — 매장 · 날짜 줄(아래 선) → 골프장(courseInfo) → 경기 방식 · 정보.
/// 좌우 padding/global · 아래 padding/container/sm · 묶음 사이 18
class ReportScorecardDetailTop extends StatelessWidget {
  const ReportScorecardDetailTop({super.key, required this.data});

  final ReportScorecardDetailViewData data;

  // 토큰 대기: 묶음 사이 18 (Figma s-18 — Semantic gap 에 18 없음)
  static const _gap = 18.0;

  // 토큰 대기: 매장 · 날짜 줄 높이 48 (Title and Date Container)
  static const _titleHeight = 48.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.paddingGlobal,
        0,
        AppSpacing.paddingGlobal,
        AppSpacing.paddingContainerSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: _titleHeight,
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppColors.borderPrimary,
                  width: AppStroke.default_,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    data.storeText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.boldH6.copyWith(
                      color: AppColors.contentsSecondary,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.gapContentsXl),
                Text(
                  data.dateText,
                  style: AppTypography.mediumH7.copyWith(
                    color: AppColors.contentsSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: _gap),
          _CourseInfo(data: data),
          const SizedBox(height: _gap),
          _Meta(data: data),
        ],
      ),
    );
  }
}

/// courseInfo (hasBookmark off) — 골프장 bold/h2 → 6 → 지역 배지 · 코스 이름
class _CourseInfo extends StatelessWidget {
  const _CourseInfo({required this.data});

  final ReportScorecardDetailViewData data;

  @override
  Widget build(BuildContext context) {
    final nameStyle = AppTypography.mediumH7.copyWith(
      color: AppColors.contentsSecondary,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          data.courseText,
          style: AppTypography.boldH2.copyWith(
            color: AppColors.contentsPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.gapContentsMd),
        Row(
          children: [
            AppBadge(color: AppBadgeColor.grey900, text: data.regionText),
            const SizedBox(width: AppSpacing.gapContentsXl),
            Text(data.outCourseText, style: nameStyle),
            const SizedBox(width: AppSpacing.gapContentsSm),
            // 코스 사이 '|' — regular/c3 border/tertiary (시안 글자 그대로)
            Text(
              '|',
              style: AppTypography.regularC3.copyWith(
                color: AppColors.borderTertiary,
              ),
            ),
            const SizedBox(width: AppSpacing.gapContentsSm),
            Text(data.inCourseText, style: nameStyle),
          ],
        ),
      ],
    );
  }
}

/// meta — 경기 방식 아이콘 16 · 8 · 이름 ↔ 오른쪽 정보 (사이 8 · 세로선 9)
class _Meta extends StatelessWidget {
  const _Meta({required this.data});

  final ReportScorecardDetailViewData data;

  // 토큰 대기: 세로 구분선 길이 9 (meta line — 목록 줄과 같은 값)
  static const _separatorHeight = 9.0;

  @override
  Widget build(BuildContext context) {
    final style = AppTypography.mediumH7.copyWith(
      color: AppColors.contentsSecondary,
    );
    final isMatch = data.gameType == ReportScorecardDetailGameType.match;
    return Row(
      children: [
        SvgPicture.asset(
          isMatch
              ? ReportScorecardDetailAssets.gameModeFoursomeSm
              : ReportScorecardDetailAssets.gameModeStrokeSm,
          height: AppSize.icon3xs,
        ),
        const SizedBox(width: AppSpacing.gapContentsLg),
        Text(data.gameModeText, style: style),
        const Spacer(),
        for (var i = 0; i < data.metaList.length; i++) ...[
          if (i > 0) ...[
            const SizedBox(width: AppSpacing.gapContentsLg),
            Container(
              width: AppStroke.thin,
              height: _separatorHeight,
              color: AppColors.borderTertiary,
            ),
            const SizedBox(width: AppSpacing.gapContentsLg),
          ],
          Text(data.metaList[i], style: style),
        ],
      ],
    );
  }
}
