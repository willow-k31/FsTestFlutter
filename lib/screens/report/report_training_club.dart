import 'package:flutter/material.dart';

import '../../components/button/app_button.dart';
import '../../components/container/app_container.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_training_list_item.dart';
import 'report_training_view.dart';

/// 클럽 측정 (Figma containerContentsDefault) — 줄(report/trainingList) 이어 붙임 + 전체보기 버튼 Sm · Line
/// 화면 마지막 컨테이너 — 구분선 없음, 아래 30 + padding/screen-bottom 40
class ReportTrainingClub extends StatelessWidget {
  const ReportTrainingClub({
    super.key,
    required this.data,
    this.onClubTap,
    this.onAllViewTap,
  });

  final ReportTrainingViewData data;
  final ValueChanged<int>? onClubTap;
  final VoidCallback? onAllViewTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppContainer(
          titleText: data.clubTitleText,
          hasCount: data.clubCountText != null,
          totalCount: data.clubCountText,
          hasSubText: data.clubSubText != null,
          subText: data.clubSubText,
          hasIcon: false,
          hasDivider: false,
          // 시안(11-18): 마지막 컨테이너 — 아래 40(screen-bottom)이 컨테이너 안으로
          isLast: true,
          contents: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 시안(11-18): contents 슬롯 gap 10 (gap/contents/card) — 줄 사이 · 버튼 위
              for (var i = 0; i < data.clubList.length; i++) ...[
                if (i > 0) const SizedBox(height: AppSpacing.gapContentsCard),
                ReportTrainingListItem(
                  data: data.clubList[i],
                  onTap: onClubTap == null ? null : () => onClubTap!(i),
                ),
              ],
              if (data.allViewText != null) ...[
                const SizedBox(height: AppSpacing.gapContentsCard),
                AppButton(
                  size: AppButtonSize.sm,
                  type: AppButtonType.line,
                  color: AppButtonColor.grey,
                  btnText: data.allViewText!,
                  onTap: onAllViewTap,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
