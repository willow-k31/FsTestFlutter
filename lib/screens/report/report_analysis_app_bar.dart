import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../components/app_bar/app_app_bar.dart';
import '../../theme/app_tokens.dart';
import 'report_analysis_assets.dart';

/// 앱 바 — AppAppBar(가운데 제목 · 뒤로) + 오른쪽 공유 24
/// AppAppBar 오른쪽 아이콘은 설정 · 닫기 고정이라 공유 아이콘은 같은 자리(오른쪽 18)에 얹어 그림
class ReportAnalysisAppBar extends StatelessWidget {
  const ReportAnalysisAppBar({
    super.key,
    required this.titleText,
    this.onBackTap,
    this.onShareTap,
  });

  final String titleText;
  final VoidCallback? onBackTap;
  final VoidCallback? onShareTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerRight,
      children: [
        AppAppBar(
          state: AppAppBarState.center,
          titleText: titleText,
          hasIconRight1st: false,
          hasIconRight2nd: false,
          onIconLeft: onBackTap,
        ),
        Padding(
          padding: const EdgeInsets.only(right: AppSpacing.paddingGlobal),
          child: GestureDetector(
            onTap: onShareTap,
            behavior: HitTestBehavior.opaque,
            child: SvgPicture.asset(
              ReportAnalysisAssets.share,
              width: AppSize.iconMd,
              height: AppSize.iconMd,
              colorFilter: const ColorFilter.mode(
                AppColors.contentsPrimary,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
