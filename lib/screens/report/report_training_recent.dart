import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import 'report_home_view.dart' show reportHomeEmptyOpacity;
import 'report_training_view.dart';

/// 최근 연습한 클럽 (Figma Recent Club Section) — background/secondary · 위아래 20 · 좌우 18 · 사이 4
/// 위 클럽 정보(좌우 6 · 사이 12) · 아래 누적 기록 카드
class ReportTrainingRecent extends StatelessWidget {
  const ReportTrainingRecent({super.key, required this.data});

  final ReportTrainingViewData data;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.backgroundSecondary,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingGlobal,
          vertical: AppSpacing.paddingContainerSm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gapContentsMd,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    data.recentClubTitleText,
                    style: AppTypography.boldH6.copyWith(
                      color: AppColors.contentsTertiary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gapContents2xl),
                  _ClubInfo(data: data),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gapContentsSm),
            _StatCard(statList: data.statList, isEmpty: data.isEmpty),
          ],
        ),
      ),
    );
  }
}

/// clubInfo — 왼쪽 클럽 이름 · 거리 + 등급 (사이 8, 세로 가운데) · 오른쪽 클럽 이미지 110 × 100
class _ClubInfo extends StatelessWidget {
  const _ClubInfo({required this.data});

  final ReportTrainingViewData data;

  // 토큰 대기: 클럽 이미지 영역 110 × 100 · 그림 107 × 78 (위 1)
  static const _imageBoxWidth = 110.0;
  static const _imageBoxHeight = 100.0;
  static const _imageWidth = 107.0;
  static const _imageHeight = 78.0;
  static const _imageTop = 1.0;

  // 토큰 대기: 바닥 반사 104 × 26 (위 73) · 투명도 6% (시안 multiply)
  static const _reflectionWidth = 104.0;
  static const _reflectionHeight = 26.0;
  static const _reflectionTop = 73.0;
  static const _reflectionOpacity = 0.06;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _imageBoxHeight,
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.clubNameText,
                  style: AppTypography.boldH4.copyWith(
                    color: AppColors.contentsSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.gapContentsLg),
                Row(
                  children: [
                    Text(
                      data.clubValueText,
                      // 시안(11-18): 빈 상태 거리 contents/dimed
                      style: AppTypography.boldH1.copyWith(
                        color: data.isEmpty
                            ? AppColors.contentsDimed
                            : AppColors.contentsPrimary,
                      ),
                    ),
                    if (data.clubGradeIcon != null) ...[
                      const SizedBox(width: AppSpacing.gapContentsXl),
                      SvgPicture.asset(
                        data.clubGradeIcon!,
                        width: AppSize.iconXl,
                        height: AppSize.iconXl,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            width: _imageBoxWidth,
            height: _imageBoxHeight,
            child: Stack(
              children: [
                if (data.clubReflectionImage != null)
                  Positioned(
                    left: 0,
                    top: _reflectionTop,
                    child: Opacity(
                      opacity: _reflectionOpacity,
                      child: Image.asset(
                        data.clubReflectionImage!,
                        width: _reflectionWidth,
                        height: _reflectionHeight,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                if (data.clubImage != null)
                  Positioned(
                    left: 0,
                    top: _imageTop,
                    child: Image.asset(
                      data.clubImage!,
                      width: _imageWidth,
                      height: _imageHeight,
                      fit: BoxFit.cover,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Cumulative Stats Container — surface/primary · radius/md · 위아래 18, 칸 사이 세로선 24
class _StatCard extends StatelessWidget {
  const _StatCard({required this.statList, required this.isEmpty});

  final List<ReportTrainingStatData> statList;
  final bool isEmpty;

  // 토큰 대기: 기록 칸 사이 세로선 길이 24
  static const _lineHeight = 24.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.paddingCardLg),
      decoration: BoxDecoration(
        color: AppColors.surfacePrimary,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          for (var i = 0; i < statList.length; i++) ...[
            if (i > 0)
              Container(
                width: AppStroke.thin,
                height: _lineHeight,
                color: AppColors.borderPrimary,
              ),
            Expanded(
              child: Opacity(
                opacity: isEmpty ? reportHomeEmptyOpacity : 1,
                child: _Stat(data: statList[i]),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// 기록 한 칸 — 이름 medium/h7 · 사이 10 · 값 bold/h2 + 단위 regular/h3 (사이 0)
class _Stat extends StatelessWidget {
  const _Stat({required this.data});

  final ReportTrainingStatData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          data.titleText,
          style: AppTypography.mediumH7.copyWith(
            color: AppColors.contentsSecondary,
          ),
        ),
        const SizedBox(height: AppSpacing.gapContentsXl),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              data.valueText,
              style: AppTypography.boldH2.copyWith(
                color: AppColors.contentsPrimary,
              ),
            ),
            Text(
              data.unitText,
              style: AppTypography.regularH3.copyWith(
                color: AppColors.contentsPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
