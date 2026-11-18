import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

/// FS 구분선 — Figma Divider 페이지 (2251:4159).
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
///
/// - dividerDefault (2251:4238) — 1 · border/primary
/// - dividerThin (3368:2913) — 0.5 · border/primary
/// - space (2251:4233) — 12 · border/muted, 화면 폭

enum AppDividerType { default_, thin }

/// 구분선 — 폭은 부모를 채운다. 좌우 여백이 필요한 화면은 부모에 여백을 준다
class AppDivider extends StatelessWidget {
  const AppDivider({super.key, this.type = AppDividerType.default_});

  final AppDividerType type;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: type == AppDividerType.thin ? AppStroke.thin : AppStroke.divider,
      color: AppColors.borderPrimary,
    );
  }
}

/// space — 섹션 사이 12 두께 띠. 화면 폭 가득(좌우 여백 없이)
class AppSpace extends StatelessWidget {
  const AppSpace({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppStroke.space,
      color: AppColors.borderMuted,
    );
  }
}
