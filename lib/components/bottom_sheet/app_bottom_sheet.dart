import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import '../button/app_button_combination.dart';
import 'app_bottom_sheet_header.dart';

/// 바텀시트 한 벌 — 헤더 + 콘텐츠 + 하단 버튼.
///
/// **변수명은 디자인 콘솔(Figma 변형 속성)을 그대로 따른다.**
/// 디자이너와 개발이 같은 이름을 쓰기로 했다. 디자인에 없는 것만 개발이 더한다.
///
///   디자인 변수 : headerType · hasHandlebar · titleAlign · titleText ·
///                hasBtnL · leftBtnText · hasBtnR · hasBottomBtn ·
///                buttonCount · buttonText · middleBtnText · cancelBtnText ·
///                hasTextBtn · textBtnText · maxHeight · contentFade · backdropDismiss
///   개발 추가   : content(슬롯) · contentPadding · scrollable · 각종 콜백
///
/// **시안에 없는 층이다.** Figma 는 헤더(`924:2520`·`924:2202`)와
/// 버튼(`924:2024`·`924:2028`)만 컴포넌트로 두고, 이 셋을 묶는 바깥은
/// 템플릿 12개가 전부 맨 `<frame>` 으로 손조립돼 있다.
/// 묶는 층이 없어서 헤더 좌우가 20/24, 콘텐츠 폭이 320/324 로 갈렸다.
///
/// ```dart
/// AppBottomSheet.show(
///   context,
///   titleText: '시간 선택',
///   content: TimeListContent(...),
///   buttonText: '적용',
/// )
/// ```
class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.headerType = AppBottomSheetHeaderType.header,
    this.hasHandlebar = true,
    this.titleAlign = AppBottomSheetTitleAlign.left,
    this.titleText,
    this.hasBtnL = false,
    this.leftBtnText,
    this.hasBtnR = true,
    this.hasBottomBtn = true,
    this.buttonCount = 1,
    this.buttonText = 'Text',
    this.middleBtnText,
    this.cancelBtnText,
    this.hasTextBtn = false,
    this.textBtnText,
    this.maxHeight = AppBottomSheetMaxHeight.option,
    this.contentFade = true,
    // ── 개발 추가 ──
    required this.content,
    this.contentPadding = true,
    this.scrollable = true,
    this.onBtnL,
    this.onBtnR,
    this.onButtonPressed,
    this.onMiddleBtnPressed,
    this.onCancelBtnPressed,
    this.onTextBtnPressed,
  });

  /// 디자인 콘솔 `headerType`
  final AppBottomSheetHeaderType headerType;

  /// 디자인 콘솔 `hasHandlebar`. 기본값도 콘솔과 같이 true.
  /// 시안 A계열(`924:2520`, 핸들바 없음) 프레임을 옮길 때는 명시적으로 끈다.
  final bool hasHandlebar;

  /// 디자인 콘솔 `titleAlign`
  final AppBottomSheetTitleAlign titleAlign;

  /// 디자인 콘솔 `titleText`. null 이면 타이틀 행 없이 빈 헤더가 된다.
  final String? titleText;

  /// 디자인 콘솔 `hasBtnL`
  final bool hasBtnL;

  /// 디자인 콘솔 `leftBtnText`
  final String? leftBtnText;

  /// 디자인 콘솔 `hasBtnR`
  final bool hasBtnR;

  /// 디자인 콘솔 `hasBottomBtn` — 끄면 버튼 영역 자체가 없다(시안 6·7번).
  final bool hasBottomBtn;

  /// 디자인 콘솔 `buttonCount`
  final int buttonCount;

  /// 디자인 콘솔 `buttonText`
  final String buttonText;

  /// 디자인 콘솔 `middleBtnText`
  final String? middleBtnText;

  /// 디자인 콘솔 `cancelBtnText`
  final String? cancelBtnText;

  /// 디자인 콘솔 `hasTextBtn`
  final bool hasTextBtn;

  /// 디자인 콘솔 `textBtnText`
  final String? textBtnText;

  /// 디자인 콘솔 `maxHeight`
  final AppBottomSheetMaxHeight maxHeight;

  /// 디자인 콘솔 `contentFade` — 콘텐츠 스크롤 시 상·하단 fade.
  final bool contentFade;

  /// 개발 추가 — 콘텐츠 슬롯. 시트마다 완전히 달라 자유롭게 받는다.
  final Widget content;

  /// 개발 추가 — 콘텐츠 좌우 20 을 한 벌이 줄지 여부.
  /// 리스트 행이 시트 폭 전체를 터치 영역으로 써야 하면 false 로 끄고
  /// 콘텐츠 쪽에서 직접 준다.
  final bool contentPadding;

  /// 개발 추가 — 콘텐츠가 최대 높이를 넘을 때 스크롤할지 여부.
  final bool scrollable;

  /// 개발 추가 — 디자인에는 표시 여부만 있고 동작이 없다.
  final VoidCallback? onBtnL;
  final VoidCallback? onBtnR;
  final VoidCallback? onButtonPressed;
  final VoidCallback? onMiddleBtnPressed;
  final VoidCallback? onCancelBtnPressed;
  final VoidCallback? onTextBtnPressed;

  /// 콘텐츠 좌우 마진. 가이드 문구 "헤더, 콘텐츠의 좌우 Margin 20".
  static const horizontalPadding = 20.0;

  /// contentFade 그라데이션 높이. 시안 fade 영역(`924:2884`) 기준.
  /// 콘솔 contentFade 와 동일 — 높이 84, 정지점 90% (4차 img/gra 3522:4979).
  /// 3차 노드(924:2884)의 40 · 53.5% 는 gradation 버튼 fade 값이라 혼동이었다.
  static const _fadeHeight = 84.0;

  @override
  Widget build(BuildContext context) {
    // 시안은 하단 내비가 없는 상태로 그려져 있어 그대로 옮기면 버튼이 물리키에 가린다.
    // 배경(흰색)은 화면 끝까지 깔고, 버튼만 그 위로 올린다.
    final safeBottom = MediaQuery.viewPaddingOf(context).bottom;

    Widget body = content;
    if (contentPadding) {
      body = Padding(
        padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
        child: body,
      );
    }
    if (scrollable) {
      // contentFade 는 콘솔과 같이 **스크롤로 가려진 쪽에만** 건다.
      // 늘 그리면 스크롤이 없는 시트에도 254 짜리 띠가 남는다(실측으로 잡음).
      body = contentFade
          ? _ScrollFadeBody(child: body)
          : SingleChildScrollView(child: body);
    }

    return ConstrainedBox(
      // 시안 높이는 내비 영역이 없는 값이라, 그만큼 더해야 내용이 안 줄어든다.
      constraints: BoxConstraints(maxHeight: maxHeight.value + safeBottom),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.surfacePrimary,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppBottomSheetHeader(
              headerType: headerType,
              hasHandlebar: hasHandlebar,
              titleAlign: titleAlign,
              titleText: titleText,
              hasBtnL: hasBtnL,
              leftBtnText: leftBtnText,
              hasBtnR: hasBtnR,
              onBtnL: onBtnL,
              onBtnR: onBtnR ?? () => Navigator.of(context).maybePop(),
            ),
            Flexible(child: body),
            if (hasBottomBtn)
              // 바텀시트 Figma 변수(buttonCount · hasTextBtn)를 Button 의 buttonCombination 으로 옮긴다
              AppButtonCombination(
                type: hasTextBtn
                    ? AppButtonCombinationType.text
                    : AppButtonCombinationType.default_,
                hasCancel: buttonCount >= 2,
                hasMiddle: buttonCount >= 3,
                cancelText: cancelBtnText ?? '',
                middleText: middleBtnText ?? '',
                confirmText: buttonText,
                textBtn: textBtnText ?? '',
                onCancel: onCancelBtnPressed,
                onMiddle: onMiddleBtnPressed,
                onConfirm: onButtonPressed,
                onTextBtn: onTextBtnPressed,
              ),
            // 물리키(제스처 바) 높이만큼 시트를 위로 올린다.
            if (safeBottom > 0) SizedBox(height: safeBottom),
          ],
        ),
      ),
    );
  }

  /// 실제로 화면에 띄운다. 시안이 폭 360 기준이라 좌우를 꽉 채운다.
  static Future<T?> show<T>(
    BuildContext context, {
    AppBottomSheetHeaderType headerType = AppBottomSheetHeaderType.header,
    bool hasHandlebar = true,
    AppBottomSheetTitleAlign titleAlign = AppBottomSheetTitleAlign.left,
    String? titleText,
    bool hasBtnL = false,
    String? leftBtnText,
    bool hasBtnR = true,
    bool hasBottomBtn = true,
    int buttonCount = 1,
    String buttonText = 'Text',
    String? middleBtnText,
    String? cancelBtnText,
    bool hasTextBtn = false,
    String? textBtnText,
    AppBottomSheetMaxHeight maxHeight = AppBottomSheetMaxHeight.option,
    bool contentFade = true,

    /// 디자인 콘솔 `backdropDismiss` — 백드롭 클릭 시 닫기.
    bool backdropDismiss = true,
    required Widget content,
    bool contentPadding = true,
    bool scrollable = true,
    VoidCallback? onBtnL,
    VoidCallback? onBtnR,
    VoidCallback? onButtonPressed,
    VoidCallback? onMiddleBtnPressed,
    VoidCallback? onCancelBtnPressed,
    VoidCallback? onTextBtnPressed,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: _barrierColor,
      isScrollControlled: true,
      isDismissible: backdropDismiss,
      builder: (_) => AppBottomSheet(
        headerType: headerType,
        hasHandlebar: hasHandlebar,
        titleAlign: titleAlign,
        titleText: titleText,
        hasBtnL: hasBtnL,
        leftBtnText: leftBtnText,
        hasBtnR: hasBtnR,
        hasBottomBtn: hasBottomBtn,
        buttonCount: buttonCount,
        buttonText: buttonText,
        middleBtnText: middleBtnText,
        cancelBtnText: cancelBtnText,
        hasTextBtn: hasTextBtn,
        textBtnText: textBtnText,
        maxHeight: maxHeight,
        contentFade: contentFade,
        content: content,
        contentPadding: contentPadding,
        scrollable: scrollable,
        onBtnL: onBtnL,
        onBtnR: onBtnR,
        onButtonPressed: onButtonPressed,
        onMiddleBtnPressed: onMiddleBtnPressed,
        onCancelBtnPressed: onCancelBtnPressed,
        onTextBtnPressed: onTextBtnPressed,
      ),
    );
  }

  /// 딤 배경 — transparent/dim (gray/900 50%) · 블러 없음 (팝업과 같음)
  static const _barrierColor = AppColors.transparentDim;
}

/// 콘솔 `contentFade` — 스크롤로 가려진 쪽에만 흰 그라데이션을 덮는다.
///
/// 콘솔이 `contentFade && fadeTop` / `contentFade && fadeBottom` 으로
/// 스크롤 위치를 보고 켜므로 여기도 같게 맞춘다. 늘 그리면 스크롤이 없는
/// 시트에도 띠가 남는다 — 기기 캡처에서 254 로 잡혔다.
class _ScrollFadeBody extends StatefulWidget {
  const _ScrollFadeBody({required this.child});

  final Widget child;

  @override
  State<_ScrollFadeBody> createState() => _ScrollFadeBodyState();
}

class _ScrollFadeBodyState extends State<_ScrollFadeBody> {
  bool _fadeTop = false;
  bool _fadeBottom = false;

  /// 소수점 오차로 깜빡이지 않도록 1px 여유를 둔다.
  static const _epsilon = 1.0;

  void _sync(ScrollMetrics m) {
    final top = m.extentBefore > _epsilon;
    final bottom = m.extentAfter > _epsilon;
    if (top != _fadeTop || bottom != _fadeBottom) {
      // 레이아웃 도중에는 setState 를 못 부른다.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {
          _fadeTop = top;
          _fadeBottom = bottom;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: (n) {
            _sync(n.metrics);
            return false;
          },
          // 스크롤이 없어도 최초 metrics 를 받아야 판단이 선다.
          child: NotificationListener<ScrollMetricsNotification>(
            onNotification: (n) {
              _sync(n.metrics);
              return false;
            },
            child: SingleChildScrollView(child: widget.child),
          ),
        ),
        if (_fadeTop)
          Positioned(top: 0, left: 0, right: 0, child: _gradient(true)),
        if (_fadeBottom)
          Positioned(bottom: 0, left: 0, right: 0, child: _gradient(false)),
      ],
    );
  }

  Widget _gradient(bool isTop) {
    return IgnorePointer(
      child: SizedBox(
        height: AppBottomSheet._fadeHeight,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: isTop ? Alignment.topCenter : Alignment.bottomCenter,
              end: isTop ? Alignment.bottomCenter : Alignment.topCenter,
              // 콘솔: surface 0% → transparent 90%
              colors: const [AppColors.surfacePrimary, Color(0x00FFFFFF)],
              stops: const [0.0, 0.9],
            ),
          ),
        ),
      ),
    );
  }
}

/// 시안이 정해 둔 최대 높이 두 가지. 디자인 콘솔 `maxHeight` 와 같은 이름·같은 값.
/// Template 프레임의 안내 문구에 그대로 적혀 있다.
enum AppBottomSheetMaxHeight {
  /// "필터 및 옵션 선택 바텀시트의 경우 최대 높이 : 482"
  option(482),

  /// "그 외 : 약관, 안내문, 캘린더의 경우 최대 높이 630"
  document(630);

  const AppBottomSheetMaxHeight(this.value);

  final double value;
}
