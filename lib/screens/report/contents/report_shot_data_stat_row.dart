import 'package:flutter/material.dart';

import '../../../theme/app_tokens.dart';
import '../report_shot_data_compare_view.dart';

/// 평균보다 높고 낮음 글자 색 — 좋음 contents/brand · 나쁨 functional/s1
// 토큰 대기: functional/s1 #FF9D88 (Semantic 에 없음 — 값이 같은 score/eagle 사용)
const _worseColor = AppColors.scoreEagle;

/// 비교 한 줄 (Figma Stat row) — 좌우 4 · 위아래 20, 세 칸 같은 폭
/// 양쪽 값 bold/h1 + 단위 regular/h3 (contents/secondary, 사이 1)
/// 가운데 이름 bold/h6 primary → 4 → 비교 medium/c1
class ReportShotDataStatRow extends StatelessWidget {
  const ReportShotDataStatRow({super.key, required this.data});

  final ReportShotDataCompareStatData data;

  // 토큰 대기: 이름 · 비교 문구 글자 상자 높이 19 · 13
  // (시안 고정 높이 — 줄 높이 20 · 18 보다 작아 글자가 위아래로 조금 넘침, 줄 높이 76 의 근거)
  static const _nameHeight = 19.0;
  static const _compareHeight = 13.0;

  /// 시안처럼 고정 높이 상자 가운데에 글자를 두고 넘치는 만큼 위아래로 그림
  Widget _box(double height, Widget child) => SizedBox(
    height: height,
    child: OverflowBox(maxHeight: double.infinity, child: child),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingContents3xs,
        vertical: AppSpacing.paddingContents2xl,
      ),
      child: Row(
        children: [
          Expanded(child: _value(data.myValueText, data.myUnitText)),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _box(
                  _nameHeight,
                  Text(
                    data.nameText,
                    textAlign: TextAlign.center,
                    style: AppTypography.boldH6.copyWith(
                      color: AppColors.contentsPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.gapContentsSm),
                _box(
                  _compareHeight,
                  Text(
                    data.compareText,
                    textAlign: TextAlign.center,
                    style: AppTypography.mediumC1.copyWith(
                      color: data.isBetter
                          ? AppColors.contentsBrand
                          : _worseColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(child: _value(data.otherValueText, data.otherUnitText)),
        ],
      ),
    );
  }

  Widget _value(String value, String unit) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        value,
        style: AppTypography.boldH1.copyWith(
          color: AppColors.contentsSecondary,
        ),
      ),
      const SizedBox(width: AppSpacing.gapContentsValueText),
      Text(
        unit,
        style: AppTypography.regularH3.copyWith(
          color: AppColors.contentsSecondary,
        ),
      ),
    ],
  );
}
