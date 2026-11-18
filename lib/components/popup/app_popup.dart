import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import '../button/app_button.dart' show AppRippleBox;

/// 팝업 한 벌 — 시안 `PopupDefault` (`3522:5417`, 324×316).
///
/// **변수명은 디자인 콘솔(Figma 변형 속성)을 그대로 따른다.**
/// 예전엔 시안 컴포넌트 세트(`989:12566`)의 Type 5종(standard · row ·
/// textWithList · slot · progress)을 이름 있는 생성자로 뒀다. 콘솔이 하나의
/// PopupDefault 에 bool 변수 조합으로 정리하면서 여기도 같은 모델로 다시 세웠다.
///
///   디자인 변수 : hasTitle · title · hasContainer · hasDescription · description ·
///                hasContents · hasBtnCancel · hasBtnConfirm · cancelText ·
///                confirmText · backdropDismiss
///   개발 추가   : contents(슬롯) · onCancel · onConfirm
///
/// 시안 실측 (get_metadata `3522:5417`)
///   패널 324 · pt 24 · pb 18 · px 18 · radius 16
///   Text Container 288 — 안쪽 px 6 이라 **글자 폭 276, 버튼 폭 288**(139+10+139)
///   Title 26 → gap 10 → contentsContainer( Description 60 → gap 20 → Contents 96 )
///   본문 → gap 20 → Btn Container 42
///
/// 옛 Type 은 이렇게 대응한다.
///   Default        → 기본값 (hasContents=false)
///   Row            → contents: [AppPopupInfoRow] 목록
///   Text with List → contents: AppPopupRowDescriptionList
///   Slot           → contents: 아무 위젯
///   progress       → PopupDefault 가 아니다. [AppPopupProgress] 로 따로 둔다.
class AppPopup extends StatelessWidget {
  const AppPopup({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.hasTitle = true,
    this.title,
    this.hasContainer = true,
    this.hasDescription = true,
    this.description,
    this.hasContents = true,
    this.hasBtnCancel = true,
    this.hasBtnConfirm = true,
    this.cancelText = 'Cancel',
    this.confirmText = 'Confirm',
    // ── 개발 추가 ──
    this.contents,
    this.onCancel,
    this.onConfirm,
  });

  /// 디자인 콘솔 `hasTitle`
  final bool hasTitle;

  /// 디자인 콘솔 `title` — bold/h2. 여러 줄 허용(콘솔 whitespace-pre-line).
  /// null 이면 hasTitle 이 켜져 있어도 타이틀 행을 그리지 않는다.
  final String? title;

  /// 디자인 콘솔 `hasContainer` — 설명 + 콘텐츠를 묶는 층. 끄면 둘 다 빠진다.
  final bool hasContainer;

  /// 디자인 콘솔 `hasDescription`
  final bool hasDescription;

  /// 디자인 콘솔 `description` — reg/h8. null 이면 그리지 않는다.
  final String? description;

  /// 디자인 콘솔 `hasContents` — Contents 슬롯 표시. max-h 280.
  final bool hasContents;

  /// 디자인 콘솔 `hasBtnCancel` — action/secondary 버튼
  final bool hasBtnCancel;

  /// 디자인 콘솔 `hasBtnConfirm` — action/primary 버튼
  final bool hasBtnConfirm;

  /// 디자인 콘솔 `cancelText`
  final String cancelText;

  /// 디자인 콘솔 `confirmText`
  final String confirmText;

  /// 개발 추가 — Contents 슬롯(시안 `<slot name="Contents">`).
  /// 시안 기본 높이 96 이지만 내용에 맞춰 늘어나고, 280 을 넘으면 잘린다.
  final Widget? contents;

  /// 개발 추가 — 디자인에는 표시 여부만 있고 동작이 없다.
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;

  /// 시안 폭 — 324 고정. 백드롭 좌우 18 을 빼면 360 화면에 꼭 맞는다.
  static const width = 324.0;

  /// 디자인 콘솔 `hasContents` 설명 — "max-h 280"
  static const contentsMaxHeight = 280.0;

  /// 버튼 높이 — Size=h42. 바텀시트의 54 와 다르다.
  static const buttonHeight = 42.0;

  /// 패널 최대 높이 — 화면 높이의 80%
  static const maxHeightRatio = 0.8;

  /// Text Container 가 안쪽에서 한 겹 더 주는 여백(padding/popup/contents).
  /// 그래서 글자는 좌우 24(18+6), 버튼은 18 이다.
  static const _textInset = AppSpacing.paddingPopupContents;

  bool get _showTitle => hasTitle && title != null;
  bool get _showDescription =>
      hasContainer && hasDescription && description != null;
  bool get _showContents => hasContainer && hasContents && contents != null;
  bool get _showTextBlock => _showTitle || _showDescription || _showContents;
  bool get _showButtons => hasBtnCancel || hasBtnConfirm;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      // 패널은 화면 높이의 80% 를 넘기지 않는다(가이드). 넘치면 본문만 스크롤하고 버튼은 아래에 남긴다
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * maxHeightRatio,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfacePrimary,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.paddingGlobal,
        AppSpacing.paddingPopupTop,
        AppSpacing.paddingGlobal,
        AppSpacing.paddingPopupBottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_showTextBlock)
            Flexible(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: _textInset),
                  child: _buildTextBlock(),
                ),
              ),
            ),
          // 본문 ↔ 버튼 gap/container/sm 20
          if (_showTextBlock && _showButtons)
            const SizedBox(height: AppSpacing.gapContainerSm),
          if (_showButtons) _buildButtons(),
        ],
      ),
    );
  }

  /// Text Container — Title → gap 10 → contentsContainer(Description → gap 20 → Contents)
  Widget _buildTextBlock() {
    final showContainer = _showDescription || _showContents;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_showTitle)
          Text(
            title!,
            style: AppTypography.boldH2.copyWith(
              color: AppColors.contentsPrimary,
            ),
          ),
        // 타이틀 ↔ 컨테이너 gap/contents/xl 10
        if (_showTitle && showContainer)
          const SizedBox(height: AppSpacing.gapContentsXl),
        if (_showDescription)
          Text(
            description!,
            style: AppTypography.regularH8.copyWith(
              color: AppColors.contentsPrimary,
            ),
          ),
        // 설명 ↔ 콘텐츠 gap/container/sm 20
        if (_showDescription && _showContents)
          const SizedBox(height: AppSpacing.gapContainerSm),
        if (_showContents)
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: contentsMaxHeight),
            child: ClipRect(child: contents),
          ),
      ],
    );
  }

  /// Btn Container — 있는 버튼만, 같은 폭, gap/contents/xl 10.
  Widget _buildButtons() {
    return Row(
      children: [
        if (hasBtnCancel)
          Expanded(
            child: _PopupButton(
              label: cancelText,
              primary: false,
              onPressed: onCancel,
            ),
          ),
        if (hasBtnCancel && hasBtnConfirm)
          const SizedBox(width: AppSpacing.gapContentsXl),
        if (hasBtnConfirm)
          Expanded(
            child: _PopupButton(label: confirmText, onPressed: onConfirm),
          ),
      ],
    );
  }

  /// 실제로 띄운다. 변수를 콘솔에서 맞춘 그대로 넘긴다.
  static Future<T?> show<T>(
    BuildContext context, {
    bool hasTitle = true,
    String? title,
    bool hasContainer = true,
    bool hasDescription = true,
    String? description,
    bool hasContents = true,
    bool hasBtnCancel = true,
    bool hasBtnConfirm = true,
    String cancelText = 'Cancel',
    String confirmText = 'Confirm',

    /// 디자인 콘솔 `backdropDismiss` — 백드롭 클릭 시 닫기.
    bool backdropDismiss = true,
    Widget? contents,
    VoidCallback? onCancel,
    VoidCallback? onConfirm,
  }) {
    return present<T>(
      context,
      AppPopup(
        hasTitle: hasTitle,
        title: title,
        hasContainer: hasContainer,
        hasDescription: hasDescription,
        description: description,
        hasContents: hasContents,
        hasBtnCancel: hasBtnCancel,
        hasBtnConfirm: hasBtnConfirm,
        cancelText: cancelText,
        confirmText: confirmText,
        contents: contents,
        onCancel: onCancel,
        onConfirm: onConfirm,
      ),
      backdropDismiss: backdropDismiss,
    );
  }

  /// 이미 만든 팝업 위젯을 띄운다 — 갤러리 · 검수 케이스 · [AppPopupProgress] 용.
  static Future<T?> present<T>(
    BuildContext context,
    Widget popup, {
    bool backdropDismiss = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: backdropDismiss,
      barrierColor: barrierColor,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        // 콘솔 백드롭 px 18 — 360 화면에서 324 가 꼭 맞는다
        insetPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingGlobal,
        ),
        child: popup,
      ),
    );
  }

  /// 딤 배경 — transparent/dim (gray/900 50%) · 블러 없음
  static const barrierColor = AppColors.transparentDim;
}

class _PopupButton extends StatelessWidget {
  const _PopupButton({
    required this.label,
    this.primary = true,
    this.onPressed,
  });

  final String label;

  /// true = action/primary(brand 채움 + white), false = action/secondary(bg/secondary 채움 + contents/secondary)
  final bool primary;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    // 누르면 리플(motion-ripple) — Confirm action/primary-press · Cancel action/secondary-press
    return AppRippleBox(
      onTap: onPressed,
      // Size=h42 고정. 안쪽 px 24(padding-900) · py 4(padding-100)
      height: AppPopup.buttonHeight,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingContents3xl,
        vertical: AppSpacing.paddingContents3xs,
      ),
      color: primary ? AppColors.actionPrimary : AppColors.actionSecondary,
      splashColor: primary ? AppRipple.onBrand : AppRipple.onLight,
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTypography.boldH6.copyWith(
          color: primary
              ? AppColors.contentsWhite
              : AppColors.contentsSecondary,
        ),
      ),
    );
  }
}
