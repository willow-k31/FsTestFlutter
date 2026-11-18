import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// 골든 공용 — Spoqa Han Sans Neo 를 읽고 375 폭 화면으로 그린다.
Future<void> loadAppFonts() async {
  final loader = FontLoader('SpoqaHanSansNeo');
  for (final w in ['Light', 'Regular', 'Medium', 'Bold']) {
    loader.addFont(rootBundle.load('assets/fonts/SpoqaHanSansNeo-$w.ttf'));
  }
  await loader.load();
}

/// [height] 는 Figma 프레임 높이 그대로 (스크롤 화면은 전체 높이)
Future<void> pumpScreen(
  WidgetTester tester,
  Widget screen, {
  double width = 375,
  double height = 812,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'SpoqaHanSansNeo'),
      home: screen,
    ),
  );
  await tester.pumpAndSettle();
}
