import 'package:flutter/material.dart';

import '../../components/button/app_button.dart';
import '../../components/container/app_container.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_club_detail_card.dart';
import 'report_club_detail_view.dart';

/// 나의 샷 데이터 (Figma containerContentsDefault) — 칸 3열(report/clubDataCard) + 모든 기록 보기 Sm · Line
/// 화면 마지막 컨테이너 — 구분선 없음, 아래 30 + padding/screen-bottom 40
class ReportClubDetailData extends StatelessWidget {
  const ReportClubDetailData({
    super.key,
    required this.data,
    this.onAllViewTap,
  });

  final ReportClubDetailViewData data;
  final VoidCallback? onAllViewTap;

  static const _columnCount = 3;

  @override
  Widget build(BuildContext context) {
    final cards = data.cardList;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppContainer(
          titleText: data.dataTitleText,
          totalCount: data.dataCountText,
          hasSubText: false,
          hasIcon: false,
          hasDivider: false,
          // 시안(11-18): 마지막 컨테이너 — 아래 40(screen-bottom)이 컨테이너 안으로
          isLast: true,
          contents: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 시안: 칸 사이 · 줄 사이 간격 없음
              for (var r = 0; r < cards.length; r += _columnCount)
                Row(
                  children: [
                    for (var c = r; c < r + _columnCount; c++)
                      Expanded(
                        child: c < cards.length
                            ? ReportClubDetailCard(data: cards[c])
                            : const SizedBox.shrink(),
                      ),
                  ],
                ),
              // 시안(11-18): 버튼 위 gap 10 (gap/contents/card)
              const SizedBox(height: AppSpacing.gapContentsCard),
              AppButton(
                size: AppButtonSize.sm,
                type: AppButtonType.line,
                color: AppButtonColor.grey,
                btnText: data.allViewText,
                onTap: onAllViewTap,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
