import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

/// FS 단계 표시 — Figma Stepper 페이지 (2165:8500).
///
/// Bar Type
/// - stepperBar (2165:8670) — 막대 하나 · 높이 4 · radius 8. Focus border/brand · Default border/primary
/// - stepperBarHorizontal (2165:8548) — 막대 4 ~ 5개(hasStep5) 폭을 나눔 · 간격 6
///
/// Number Type
/// - stepperNumber (2165:8601) — 원 24 · 숫자 bold/h6 흰색. Focus contents/brand · Default contents/muted
/// - stepperNumberHorizontal (2165:8618) — 원 4개 · 간격 10. 현재 단계만 brand + 단계 이름(bold/h2) + 점선

/// Figma state — Focus | Default
enum AppStepperState { focus, default_ }

/// stepperBar — 높이 4 · radius/md 8
class AppStepperBar extends StatelessWidget {
  const AppStepperBar({super.key, this.state = AppStepperState.focus});

  final AppStepperState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: AppMotion.colorMs),
      height: 4,
      decoration: BoxDecoration(
        color: state == AppStepperState.focus
            ? AppColors.borderBrand
            : AppColors.borderPrimary,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
    );
  }
}

/// stepperBarHorizontal — 막대가 폭을 똑같이 나눔 · 간격 gap/contents/md 6.
/// [indicator] 01 ~ 05 = 지금 단계(1 부터). 이 단계까지 막대가 채워진다
class AppStepperBarHorizontal extends StatelessWidget {
  const AppStepperBarHorizontal({
    super.key,
    this.indicator = 1,
    this.hasStep5 = true,
  });

  final int indicator;

  /// 단계 5개(끄면 4개)
  final bool hasStep5;

  @override
  Widget build(BuildContext context) {
    final total = hasStep5 ? 5 : 4;
    final cur = indicator.clamp(1, total);
    return Semantics(
      label: '단계',
      value: '$total단계 중 $cur단계',
      child: Row(
        children: [
          for (var i = 0; i < total; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.gapContentsMd),
            Expanded(
              child: AppStepperBar(
                state: i < cur
                    ? AppStepperState.focus
                    : AppStepperState.default_,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// stepperNumber — 원 24 · radius 12. 숫자 bold/h6 14/20 contents/white
class AppStepperNumber extends StatelessWidget {
  const AppStepperNumber({
    super.key,
    this.number = 1,
    this.state = AppStepperState.default_,
  });

  final int number;
  final AppStepperState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: AppMotion.colorMs),
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: state == AppStepperState.focus
            ? AppColors.contentsBrand
            : AppColors.contentsMuted,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Text(
        '$number',
        style: AppTypography.boldH6.copyWith(color: AppColors.contentsWhite),
      ),
    );
  }
}

/// 점선 — border/tertiary 1 · 1 그리고 5 띄움
class _DottedLine extends StatelessWidget {
  const _DottedLine();

  @override
  Widget build(BuildContext context) =>
      const SizedBox(height: 1, child: CustomPaint(painter: _DotPainter()));
}

class _DotPainter extends CustomPainter {
  const _DotPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.borderTertiary;
    for (double x = 0; x < size.width; x += 6) {
      canvas.drawRect(Rect.fromLTWH(x, 0, 1, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

const _sampleTitles = ['대회 정보', '조건 설정', '코스 및 난이도 선택', '시상 선택 및 약관 동의'];

/// stepperNumberHorizontal — 간격 gap/contents/xl 10. [지난 단계] [지금 단계 원 · 이름] [점선] [남은 단계].
/// 마지막 단계면 점선이 지금 단계 앞에 온다(시안 number=4). 원은 지금 단계만 brand, 나머지 contents/muted
class AppStepperNumberHorizontal extends StatelessWidget {
  const AppStepperNumberHorizontal({
    super.key,
    this.number = 1,
    this.titles = _sampleTitles,
  });

  /// Figma number 1 ~ 4 — 지금 단계
  final int number;

  /// 단계 이름 — 지금 단계 옆에 bold/h2 18/26
  final List<String> titles;

  @override
  Widget build(BuildContext context) {
    final total = titles.length;
    final cur = number.clamp(1, total);
    final last = cur == total;
    Widget circle(int n) => AppStepperNumber(
      number: n,
      state: n == cur ? AppStepperState.focus : AppStepperState.default_,
    );
    final items = <Widget>[
      for (var n = 1; n < cur; n++) circle(n),
      if (last) const Expanded(child: _DottedLine()),
      circle(cur),
      Text(
        titles[cur - 1],
        maxLines: 1,
        style: AppTypography.boldH2.copyWith(color: AppColors.contentsPrimary),
      ),
      if (!last) const Expanded(child: _DottedLine()),
      for (var n = cur + 1; n <= total; n++) circle(n),
    ];
    return Semantics(
      label: '$total단계 중 $cur단계 ${titles[cur - 1]}',
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.gapContentsXl),
            items[i],
          ],
        ],
      ),
    );
  }
}
