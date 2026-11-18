import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import 'report_home_assets.dart';
import 'report_home_view.dart';

/// 나의 핸디 (Figma my) — background/secondary · 위 24 · 아래 20 · 좌우 18 · 사이 10
/// 왼쪽 위 핸디 · 오른쪽 캐릭터 · 아래 기록 3칸 카드
class ReportHomeMy extends StatelessWidget {
  const ReportHomeMy({
    super.key,
    required this.data,
    this.onHelpTap,
    this.onProductTap,
  });

  final ReportHomeViewData data;
  final VoidCallback? onHelpTap;
  final VoidCallback? onProductTap;

  // 이미지 배치 — 시안 좌표 (캐릭터 상자 164 · 그림 157.4 · -2.43° 기울임, 오른쪽 9 · 위 1)
  static const _characterRight = 9.0;
  static const _characterTop = 1.0;
  static const _characterBox = 164.0;
  static const _characterSize = 157.4;
  static const _characterTurn = -2.43 * math.pi / 180;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: ColoredBox(
        color: AppColors.backgroundSecondary,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.paddingGlobal,
                AppSpacing.paddingContents3xl,
                AppSpacing.paddingGlobal,
                AppSpacing.paddingContainerSm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Profile(
                    data: data,
                    onHelpTap: onHelpTap,
                    onProductTap: onProductTap,
                  ),
                  const SizedBox(height: AppSpacing.gapContentsXl),
                  _StatCard(statList: data.statList, isEmpty: data.isEmpty),
                ],
              ),
            ),
            if (data.characterImage != null)
              Positioned(
                right: _characterRight,
                top: _characterTop,
                width: _characterBox,
                height: _characterBox,
                child: IgnorePointer(
                  child: Center(
                    child: Transform.rotate(
                      angle: _characterTurn,
                      child: Image.asset(
                        data.characterImage!,
                        width: _characterSize,
                        height: _characterSize,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Profile Section — 좌우 10 · 사이 10
class _Profile extends StatelessWidget {
  const _Profile({required this.data, this.onHelpTap, this.onProductTap});

  final ReportHomeViewData data;
  final VoidCallback? onHelpTap;
  final VoidCallback? onProductTap;

  @override
  Widget build(BuildContext context) {
    final scoreStyle = AppTypography.boldS2.copyWith(
      color: data.isEmpty ? AppColors.contentsDimed : AppColors.contentsBrand,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingContentsSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Header — '나의 핸디' + ? (아래 맞춤, 사이 4)
          GestureDetector(
            onTap: onHelpTap,
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  data.handicapTitleText,
                  style: AppTypography.boldC0.copyWith(
                    color: AppColors.contentsTertiary,
                  ),
                ),
                const SizedBox(width: AppSpacing.gapContentsSm),
                SvgPicture.asset(
                  ReportHomeAssets.help,
                  width: AppSize.icon3xs,
                  height: AppSize.icon3xs,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.gapContentsMd),
          // Profile Details — 제품 이름 + ▾ (사이 4)
          GestureDetector(
            onTap: onProductTap,
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  data.productText,
                  style: AppTypography.boldH4.copyWith(
                    color: AppColors.contentsSecondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.gapContentsSm),
                SvgPicture.asset(
                  ReportHomeAssets.arrowFilledDown,
                  width: AppSize.icon4xs,
                  height: AppSize.icon4xs,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.gapContentsXl),
          // Profile Score — 부호 · 값 (사이 2)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (data.handicapSignText != null) ...[
                Text(data.handicapSignText!, style: scoreStyle),
                const SizedBox(width: AppSpacing.gapContentsXs),
              ],
              Text(data.handicapText, style: scoreStyle),
            ],
          ),
        ],
      ),
    );
  }
}

/// Stats Section — surface/primary · radius/md · 좌우 20 · 위아래 18, 칸 사이 세로선 24
class _StatCard extends StatelessWidget {
  const _StatCard({required this.statList, required this.isEmpty});

  final List<ReportHomeStatData> statList;
  final bool isEmpty;

  // 토큰 대기: 기록 칸 사이 세로선 길이 24
  static const _lineHeight = 24.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingContainerSm,
        vertical: AppSpacing.paddingCardLg,
      ),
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

/// 기록 한 칸 — 이름 medium/h7 · 사이 10 · 값 bold/h2 + 단위 regular/h5 (사이 2)
class _Stat extends StatelessWidget {
  const _Stat({required this.data});

  final ReportHomeStatData data;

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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              data.valueText,
              style: AppTypography.boldH2.copyWith(
                color: AppColors.contentsPrimary,
              ),
            ),
            const SizedBox(width: AppSpacing.gapContentsXs),
            Text(
              data.unitText,
              style: AppTypography.regularH5.copyWith(
                color: AppColors.contentsPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
