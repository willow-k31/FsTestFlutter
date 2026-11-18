import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'app_button.dart' show AppRippleBox;

/// FS 버튼 조합 — Figma buttonCombinationDefault (2163:4282) · buttonCombinationGradation (2163:4286) ·
/// buttonCombinationText (2163:4290).
///
/// 화면 하단 lg(54) 버튼 1~3개 — 취소(grey) → 가운데(Primary) → 확인(Primary), 같은 폭 · 간격 8.
/// - default — 좌우 · 아래 12(padding/container/bottom-button). 콘텐츠 아래에 자리를 차지한다 (높이 66)
/// - gradation — 높이 150, 버튼은 아래(12)에 붙고 위는 투명 → surface/primary 53.5% fade.
///   스크롤 콘텐츠 위에 겹친다. 스크롤 영역 아래에 [gradationScrollPadding](96) 만큼 여백을 둔다
/// - text — 버튼 줄 → 16 → 텍스트 버튼(regular/h11 13/18 · action/primary), 아래 30
///
/// 변수명은 React AppButtonCombination 과 같다(Figma hasCancel · hasMiddle · textBtn).
enum AppButtonCombinationType { default_, gradation, text }

class AppButtonCombination extends StatelessWidget {
  const AppButtonCombination({
    super.key,
    this.type = AppButtonCombinationType.default_,
    this.hasCancel = true,
    this.hasMiddle = true,
    this.cancelText = 'Text',
    this.middleText = 'Text',
    this.confirmText = 'Text',
    this.textBtn = 'Button',
    this.hasFade = true,
    this.onCancel,
    this.onMiddle,
    this.onConfirm,
    this.onTextBtn,
  });

  final AppButtonCombinationType type;

  /// 좌측 grey 버튼 — Figma hasCancel
  final bool hasCancel;

  /// 가운데 Primary 버튼 — Figma hasMiddle
  final bool hasMiddle;

  /// 버튼 글자 — Figma 에서는 "Text" 고정 (개발 추가)
  final String cancelText;
  final String middleText;
  final String confirmText;

  /// type=text — 아래 텍스트 버튼. Figma textBtn
  final String textBtn;

  /// type=gradation — 버튼 위 fade. 콘텐츠를 끝까지 스크롤했거나 스크롤할 게 없으면 false (개발 추가)
  final bool hasFade;

  /// 각 버튼 동작 (개발 추가)
  final VoidCallback? onCancel;
  final VoidCallback? onMiddle;
  final VoidCallback? onConfirm;
  final VoidCallback? onTextBtn;

  /// padding/container/bottom-button — 좌우 · 아래 12
  static const padding = 12.0;

  /// default 전체 높이 (버튼 54 + 아래 12)
  static const heightDefault = 66.0;

  /// gradation 블록 높이
  static const heightGradation = 150.0;

  /// gradation 을 쓸 때 스크롤 영역 아래 여백 = 콘텐츠 기본 아래 30 + 버튼이 가리는 높이 66
  static const gradationScrollPadding = 96.0;

  @override
  Widget build(BuildContext context) {
    final row = _buttonRow();
    switch (type) {
      case AppButtonCombinationType.text:
        return ColoredBox(
          color: AppColors.surfacePrimary,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              padding,
              0,
              padding,
              AppSpacing.paddingContainerMd,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                row,
                const SizedBox(height: AppSpacing.gapContents3xl),
                // 텍스트 버튼 — 바탕 없이 리플만(action/secondary-press)
                Semantics(
                  button: true,
                  child: AppRippleBox(
                    onTap: onTextBtn,
                    splashColor: AppRipple.onLight,
                    child: Text(
                      textBtn,
                      textAlign: TextAlign.center,
                      style: AppTypography.regularH11.copyWith(
                        color: AppColors.actionPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      case AppButtonCombinationType.gradation:
        // 투명한 위쪽은 누름을 뒤(스크롤 콘텐츠)로 흘려보낸다 — 버튼만 누름을 받는다
        return SizedBox(
          height: heightGradation,
          child: Stack(
            fit: StackFit.expand,
            children: [
              IgnorePointer(
                child: AnimatedOpacity(
                  opacity: hasFade ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.surfacePrimary.withValues(alpha: 0),
                          AppColors.surfacePrimary,
                        ],
                        stops: const [0, 0.535],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: padding,
                right: padding,
                bottom: padding,
                child: row,
              ),
            ],
          ),
        );
      case AppButtonCombinationType.default_:
        return ColoredBox(
          color: AppColors.surfacePrimary,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(padding, 0, padding, padding),
            child: row,
          ),
        );
    }
  }

  /// 취소(grey) · 가운데(Primary) · 확인(Primary) — 같은 폭, 간격 gap/contents/lg 8
  Widget _buttonRow() => Row(
    spacing: AppSpacing.gapContentsLg,
    children: [
      if (hasCancel)
        Expanded(
          child: _Button(
            label: cancelText,
            primary: false,
            onPressed: onCancel,
          ),
        ),
      if (hasMiddle)
        Expanded(
          child: _Button(label: middleText, onPressed: onMiddle),
        ),
      Expanded(
        child: _Button(label: confirmText, onPressed: onConfirm),
      ),
    ],
  );
}

/// lg 버튼 54 · radius/md 8 · bold/h4 — Primary action/primary · 취소 action/secondary
class _Button extends StatelessWidget {
  const _Button({required this.label, this.primary = true, this.onPressed});

  final String label;
  final bool primary;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    // 누르면 리플(motion-ripple) — Primary action/primary-press · 취소 action/secondary-press
    return Semantics(
      button: true,
      child: AppRippleBox(
        onTap: onPressed,
        height: 54,
        color: primary ? AppColors.actionPrimary : AppColors.actionSecondary,
        splashColor: primary ? AppRipple.onBrand : AppRipple.onLight,
        child: Text(
          label,
          style: AppTypography.boldH4.copyWith(
            color: primary
                ? AppColors.contentsWhite
                : AppColors.contentsSecondary,
          ),
        ),
      ),
    );
  }
}
