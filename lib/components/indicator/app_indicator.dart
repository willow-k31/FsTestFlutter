import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import '../scorecard/app_report_table.dart' show AppScrollIndicator;

/// FS 위치 표시 — Figma Indicator 페이지 (2165:6942).
///
/// - carouselDot (2165:8349) — 점 6 · ActiveGreen · DefaultNor · DefaultMore(작은 점 4) · ActiveWhite · DefaultDim(사진 위)
/// - carouselGroup (2165:8417) — 점 5칸(간격 6, 폭 54). 현재 점이 늘 가운데, 양옆 1칸 Nor · 2칸 More
/// - scrollHorizon (2165:8459) — 가로 스크롤 표시 · 높이 4 · radius/md 8 (Score Card 샷 표와 같은 부품)

/// Figma carouselDot state
enum AppCarouselDotState {
  activeGreen,
  defaultNor,
  defaultMore,
  activeWhite,
  defaultDim,
}

/// 점 — 칸 6. activeGreen contents/brand · defaultNor border/secondary · defaultMore 같은 색 지름 4 ·
/// activeWhite 흰 · defaultDim 흰 30% (사진 위)
class AppCarouselDot extends StatelessWidget {
  const AppCarouselDot({
    super.key,
    this.state = AppCarouselDotState.activeGreen,
    this.small = false,
  });

  final AppCarouselDotState state;

  /// 지름 4 로 그린다 (defaultMore 는 늘 4. 사진 위 2칸 떨어진 점용)
  final bool small;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      AppCarouselDotState.activeGreen => AppColors.contentsBrand,
      AppCarouselDotState.defaultNor ||
      AppCarouselDotState.defaultMore => AppColors.borderSecondary,
      AppCarouselDotState.activeWhite => AppColors.contentsWhite,
      AppCarouselDotState.defaultDim => AppColors.contentsWhite.withValues(
        alpha: 0.3,
      ),
    };
    final d = small || state == AppCarouselDotState.defaultMore ? 4.0 : 6.0;
    return SizedBox(
      width: 6,
      height: 6,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: AppMotion.colorMs),
          width: d,
          height: d,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      ),
    );
  }
}

/// 점 묶음 바탕 — 시안은 밝은 바탕 하나. 사진 위(image)는 개발 추가
enum AppCarouselTheme { default_, image }

/// carouselGroup — 칸 5개(점 6 · 간격 gap padding/2xs 6, 폭 54).
/// 현재 점을 가운데 칸에 두고 앞뒤 1장은 Nor, 2장은 More(작은 점). 장이 없는 칸은 비워 둔다 — 현재 점 자리가 늘 같다
class AppCarouselGroup extends StatelessWidget {
  const AppCarouselGroup({
    super.key,
    this.count = 5,
    this.index = 0,
    this.theme = AppCarouselTheme.default_,
  });

  /// 전체 장 수 (개발 추가 — 시안 5)
  final int count;

  /// 현재 장 0 부터 (Figma dot 01 ~ 05)
  final int index;
  final AppCarouselTheme theme;

  @override
  Widget build(BuildContext context) {
    final cur = index.clamp(0, count > 0 ? count - 1 : 0);
    final image = theme == AppCarouselTheme.image;
    final active = image
        ? AppCarouselDotState.activeWhite
        : AppCarouselDotState.activeGreen;
    final near = image
        ? AppCarouselDotState.defaultDim
        : AppCarouselDotState.defaultNor;
    final far = image
        ? AppCarouselDotState.defaultDim
        : AppCarouselDotState.defaultMore;
    final dots = <Widget>[];
    for (final d in const [-2, -1, 0, 1, 2]) {
      if (dots.isNotEmpty)
        dots.add(const SizedBox(width: AppSpacing.paddingContents2xs));
      final page = cur + d;
      if (page < 0 || page >= count) {
        dots.add(const SizedBox(width: 6, height: 6));
        continue;
      }
      final state = d == 0 ? active : (d.abs() == 1 ? near : far);
      dots.add(AppCarouselDot(state: state, small: d.abs() == 2));
    }
    return Semantics(
      label: '$count장 중 ${cur + 1}번째',
      child: Row(mainAxisSize: MainAxisSize.min, children: dots),
    );
  }
}

/// Figma scrollHorizon position — Front | Back (손잡이가 앞 · 뒤 끝)
enum AppScrollHorizonPosition { front, back }

/// scrollHorizon — 높이 4 · radius/md 8. 실제 스크롤과 묶을 때는 [ratio] · [progress] 를 넘긴다
/// (AppShotTable 이 ScrollController 로 그렇게 쓴다)
class AppScrollHorizon extends StatelessWidget {
  const AppScrollHorizon({
    super.key,
    this.position = AppScrollHorizonPosition.front,
    this.ratio = 140 / 324,
    this.progress,
  });

  final AppScrollHorizonPosition position;

  /// 손잡이 폭 = 보이는 비율 0 ~ 1 (개발 추가 — 시안 140 / 324)
  final double ratio;

  /// 스크롤한 정도 0 ~ 1 (개발 추가). 비우면 [position] 으로 그린다
  final double? progress;

  @override
  Widget build(BuildContext context) {
    return AppScrollIndicator(
      ratio: ratio,
      progress: progress ?? (position == AppScrollHorizonPosition.back ? 1 : 0),
    );
  }
}
