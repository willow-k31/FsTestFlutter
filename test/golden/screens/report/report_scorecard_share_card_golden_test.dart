import 'package:design_system/screens/report/report_scorecard_share_assets.dart';
import 'package:design_system/screens/report/report_scorecard_share_card.dart';
import 'package:design_system/screens/report/report_scorecard_share_samples.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 공유 이미지 카드 360×360 — 템플릿 Default A~F · Team A · C · E · F
void main() {
  // 이름 · Figma 노드 · 데이터
  final cases = [
    ('a', '37869:30455', ReportScorecardShareSamples.cardA),
    ('b', '37869:30390', ReportScorecardShareSamples.cardB),
    ('c', '37869:30324', ReportScorecardShareSamples.cardC),
    ('d', '37869:30259', ReportScorecardShareSamples.cardD),
    ('e', '37869:30236', ReportScorecardShareSamples.cardE),
    ('f', '37869:30478', ReportScorecardShareSamples.cardF),
    ('team_a', '37869:30666', ReportScorecardShareSamples.teamCardA),
    ('team_c', '37869:30600', ReportScorecardShareSamples.teamCardC),
    ('team_e', '37869:30577', ReportScorecardShareSamples.teamCardE),
    ('team_f', '37869:30528', ReportScorecardShareSamples.teamCardF),
  ];

  for (final (name, node, data) in cases) {
    testWidgets('report_scorecard_share_card $name ($node)', (tester) async {
      await loadAppFonts();
      await pumpScreen(
        tester,
        // 화면처럼 Material 위에 둔다 (글자 기본 스타일)
        Material(
          child: Center(child: ReportScorecardShareCard(data: data)),
        ),
        width: 360,
        height: 360,
      );
      await tester.runAsync(() async {
        final context = tester.element(find.byType(ReportScorecardShareCard));
        await precacheImage(
          const AssetImage(ReportScorecardShareAssets.backgroundSample),
          context,
        );
      });
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(ReportScorecardShareCard),
        matchesGoldenFile('goldens/report_scorecard_share_card_$name.png'),
      );
    });
  }
}
