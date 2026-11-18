import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// PC 에서는 폭 375 폰 프레임 안에 창 높이에 맞춰 축소, 모바일은 전체 화면
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  static const frameWidth = 375.0;
  static const frameHeight = 812.0;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 600) return child;
        final scale = (c.maxHeight / frameHeight).clamp(0.5, 1.0);
        final mq = MediaQuery.of(context);
        return ColoredBox(
          color: AppColors.backgroundSecondary,
          child: Center(
            child: Transform.scale(
              scale: scale,
              child: Container(
                width: frameWidth,
                height: frameHeight,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.backgroundPrimary,
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  boxShadow: AppShadow.floating,
                ),
                child: MediaQuery(
                  data: mq.copyWith(
                    size: const Size(frameWidth, frameHeight),
                    padding: const EdgeInsets.only(top: 44, bottom: 34),
                    viewPadding: const EdgeInsets.only(top: 44, bottom: 34),
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
