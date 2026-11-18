import 'package:flutter/material.dart';

import '../../components/container/app_container.dart';
import '../../components/thumbnail/app_thumbnail.dart';
import '../../theme/app_tokens.dart';
import 'report_training_view.dart';

/// 스윙영상 (Figma containerContentsDefault) — thumbnailReport 가로 줄 (사이 10)
/// 시안: 줄이 오른쪽 화면 끝까지 이어짐 (Thumbnail 폭 357 · 오른쪽 18, Container 에서 잘림)
class ReportTrainingSwing extends StatelessWidget {
  const ReportTrainingSwing({super.key, required this.data, this.onSwingTap});

  final ReportTrainingViewData data;
  final ValueChanged<int>? onSwingTap;

  // thumbnailReport 고정 크기 126 (허브 AppThumbnail type=Report)
  static const _thumbnailSize = 126.0;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      titleText: data.swingTitleText,
      hasCount: data.swingCountText != null,
      totalCount: data.swingCountText,
      hasSubText: data.swingSubText != null,
      subText: data.swingSubText,
      hasIcon: false,
      contents: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth + AppSpacing.paddingGlobal;
          return SizedBox(
            height: _thumbnailSize,
            child: OverflowBox(
              alignment: Alignment.centerLeft,
              minWidth: width,
              maxWidth: width,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(right: AppSpacing.paddingGlobal),
                itemCount: data.swingList.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: AppSpacing.gapContentsCard),
                itemBuilder: (context, i) {
                  final swing = data.swingList[i];
                  return AppThumbnail(
                    type: AppThumbnailType.report,
                    title: swing.titleText,
                    value: swing.valueText,
                    image: swing.image == null
                        ? null
                        : AssetImage(swing.image!),
                    onTap: onSwingTap == null ? null : () => onSwingTap!(i),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
