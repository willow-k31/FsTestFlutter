import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../components/container/app_container.dart';
import '../../components/scorecard/app_report_table.dart';
import '../../theme/app_tokens.dart';
import 'report_scorecard_detail_view.dart';

/// 샷 기록 (containerContentsDefault, 마지막 — 아래 구분선 숨김 + padding/screen-bottom)
/// 허브 AppShotTable 은 좌우 padding/global 을 표 안에 두므로 컨테이너 좌우 여백 밖으로 화면 폭만큼 넓혀 그림.
/// 팀(플레이어 열)은 scroll — 가로 스크롤 + scrollHorizon, 개인은 fill
class ReportScorecardDetailShot extends StatelessWidget {
  const ReportScorecardDetailShot({super.key, required this.data});

  final ReportScorecardDetailViewData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppContainer(
          titleText: data.shotTitleText,
          totalCount: data.shotCountText,
          hasSubText: false,
          hasIcon: false,
          hasDivider: false,
          // 시안(11-18): 마지막 컨테이너 — 아래 40(screen-bottom)이 컨테이너 안으로
          isLast: true,
          contents: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth + AppSpacing.paddingGlobal * 2;
              return _Wide(
                width: width,
                child: AppShotTable(
                  scrollable: data.hasShotPlayer
                      ? AppShotTableScrollable.scroll
                      : AppShotTableScrollable.fill,
                  rows: data.shotList,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// 부모 폭보다 넓게(좌우로 같은 만큼) 그리고, 높이는 자식 그대로
class _Wide extends SingleChildRenderObjectWidget {
  const _Wide({required this.width, super.child});

  final double width;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderWide(width);

  @override
  void updateRenderObject(BuildContext context, _RenderWide renderObject) {
    renderObject.wide = width;
  }
}

class _RenderWide extends RenderShiftedBox {
  _RenderWide(this._wide) : super(null);

  double _wide;
  set wide(double v) {
    if (v == _wide) return;
    _wide = v;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    final c = child!;
    c.layout(BoxConstraints.tightFor(width: _wide), parentUsesSize: true);
    size = constraints.constrain(Size(constraints.maxWidth, c.size.height));
    (c.parentData! as BoxParentData).offset = Offset(
      (size.width - _wide) / 2,
      0,
    );
  }
}
