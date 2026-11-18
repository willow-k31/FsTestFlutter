import 'package:flutter/material.dart';

import '../../../theme/app_tokens.dart';

/// 샷 데이터 한 칸 (Figma report/clubDataCard)
class ReportClubDetailCardData {
  const ReportClubDetailCardData({
    required this.titleText,
    required this.valueText,
    this.isDisabled = false,
  });

  /// '구질' · '비거리'
  final String titleText;

  /// '71.2m' — 준비 안 된 값은 '데이터 준비중'
  final String valueText;

  /// 데이터 준비중 (이름 tertiary · 값 medium/h7 secondary)
  final bool isDisabled;
}

/// report/clubDataCard 113 × 108 — 이름 regular/h8 secondary · 사이 gap/contents/card · 값 bold/h4 brand
/// 허브에 없는 컴포넌트라 화면 부분으로 그림
class ReportClubDetailCard extends StatelessWidget {
  const ReportClubDetailCard({super.key, required this.data});

  final ReportClubDetailCardData data;

  // 토큰 대기: 칸 높이 108 (report/clubDataCard 고정 높이)
  static const _height = 108.0;

  // 토큰 대기: 시안 글자 상자 높이 — 이름 16 · 값 18 (줄 높이보다 작게 고정, 가운데 맞춤)
  static const _titleBoxHeight = 16.0;
  static const _valueBoxHeight = 18.0;

  /// 글자를 시안 상자 높이에 맞춰 가운데 둠 (줄 높이가 상자보다 커도 잘리지 않음)
  static Widget _box(double height, Widget child) => SizedBox(
    height: height,
    child: OverflowBox(maxHeight: double.infinity, child: child),
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _box(
            _titleBoxHeight,
            Text(
              data.titleText,
              textAlign: TextAlign.center,
              style: AppTypography.regularH8.copyWith(
                color: data.isDisabled
                    ? AppColors.contentsTertiary
                    : AppColors.contentsSecondary,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.gapContentsCard),
          _box(
            _valueBoxHeight,
            Text(
              data.valueText,
              textAlign: TextAlign.center,
              style: data.isDisabled
                  ? AppTypography.mediumH7.copyWith(
                      color: AppColors.contentsSecondary,
                    )
                  : AppTypography.boldH4.copyWith(
                      color: AppColors.contentsBrand,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
