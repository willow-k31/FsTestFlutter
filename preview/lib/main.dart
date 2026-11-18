// 미리보기 앱 · Flutter Web 프로토타입
//   flutter run -d chrome -t preview/lib/main.dart
//   flutter build web --release --no-web-resources-cdn \
//     -t preview/lib/main.dart --base-href /{배포 경로}/
import 'package:design_system/design_system.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'phone_frame.dart';
import 'routes.dart';

void main() => runApp(const PreviewApp());

class PreviewApp extends StatelessWidget {
  const PreviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FS 리포트 프로토타입',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: AppTypography.family,
        scaffoldBackgroundColor: AppColors.backgroundPrimary,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.actionPrimary),
      ),
      // 웹에서 마우스로도 끌어서 스크롤 (피커 · 목록)
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: PointerDeviceKind.values.toSet(),
      ),
      initialRoute: '/screens',
      onGenerateRoute: onGenerateRoute,
      builder: (context, child) => PhoneFrame(child: child!),
    );
  }
}
