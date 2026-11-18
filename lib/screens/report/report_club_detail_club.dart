import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import 'report_club_detail_view.dart';

/// 클럽 정보 (Figma header › clubInfo 375 × 100) — 왼쪽 클럽 이름 · 거리 + 등급 · 오른쪽 클럽 이미지 110 × 100
/// 배경은 부모 header(background/secondary) 가 칠함
class ReportClubDetailClub extends StatelessWidget {
  const ReportClubDetailClub({super.key, required this.data});

  final ReportClubDetailViewData data;

  // 토큰 대기: clubInfo 좌우 여백 24 (Figma s-24 — 간격 토큰에 같은 값 없음)
  static const _horizontalPadding = 24.0;

  // 토큰 대기: 클럽 이미지 영역 110 × 100 (img/ClubImg — 바닥 반사까지 한 장)
  static const _imageBoxWidth = 110.0;
  static const _imageBoxHeight = 100.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
      child: SizedBox(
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
                        style: AppTypography.boldH1.copyWith(
                          color: AppColors.contentsPrimary,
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
              child: data.clubImage == null
                  ? null
                  : Image.asset(data.clubImage!, fit: BoxFit.contain),
            ),
          ],
        ),
      ),
    );
  }
}
