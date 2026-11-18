import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

/// FS 토스트 — Figma Toast (2202:11773). 속성은 textNotice 한 가지.
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.

/// 배경 transparent/toast(#555F67 80%) + 배경 흐림 5 · 모서리 radius/md 8 · 위아래 padding/contents/lg 14 →
/// 글자 bold/h6 14/20 · contents/white · 가운데. 폭은 부모를 채운다(화면에서는 좌우 12 를 뺀 360 기준 336).
/// 좌우 16 은 시안에 없다 — 긴 문구가 두 줄이 될 때 가장자리에 붙지 않게 둔다(개발 추가)
class AppToast extends StatelessWidget {
  const AppToast({super.key, this.textNotice = '인증번호를 요청했습니다.'});

  final String textNotice;

  /// 콘솔 `break-keep` 대응 — 한글은 글자 단위로 줄이 바뀌므로 어절(공백) 단위로만 바뀌게
  /// 어절 안 글자 사이에 WORD JOINER(U+2060)를 넣는다 (개발 추가)
  static String keepAll(String text) =>
      text.split(' ').map((w) => w.characters.join('\u2060')).join(' ');

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppBlur.toastBackground,
          sigmaY: AppBlur.toastBackground,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.paddingContentsXl,
            vertical: AppSpacing.paddingContentsLg,
          ),
          color: AppColors.transparentToast,
          child: Text(
            keepAll(textNotice),
            textAlign: TextAlign.center,
            style: AppTypography.boldH6.copyWith(
              color: AppColors.contentsWhite,
            ),
          ),
        ),
      ),
    );
  }
}

/// 토스트를 화면 아래 40 · 좌우 12 에 띄우고 duration 뒤에 닫는다 (개발 추가 — 시안은 위치만 정한다).
/// 기기 하단 inset 이 있으면 40 에 더한다(Foundation → Safe Area). 토스트는 한 번에 하나 — 새로 띄우면 앞의 것을 바꾼다.
/// 나타날 때 8 아래에서 올라오며 선명해지고, 사라질 때 흐려진다(200ms ease-out, motion-fast).
/// Stack 의 자식으로 두고 부모(화면)에 붙인다.
class AppToastHost extends StatefulWidget {
  const AppToastHost({
    super.key,
    required this.isOpen,
    this.textNotice,
    this.toastId,
    this.onClose,
    this.duration = const Duration(milliseconds: 2000),
    this.useSafeArea = true,
  });

  /// 보이기 (개발 추가)
  final bool isOpen;
  final String? textNotice;

  /// 같은 문구를 다시 띄울 때 바꾸면 처음부터 다시 보인다 (개발 추가)
  final Object? toastId;

  /// duration 이 지나면 부른다 (개발 추가)
  final VoidCallback? onClose;

  /// 자동으로 닫히기까지. Duration.zero 면 닫지 않는다 (개발 추가)
  final Duration duration;

  /// 하단 safe area inset 을 40 에 더할지 — 부모 기준(absolute)으로 쓸 땐 false
  final bool useSafeArea;

  @override
  State<AppToastHost> createState() => _AppToastHostState();
}

class _AppToastHostState extends State<AppToastHost>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: AppMotion.colorMs),
  );
  Timer? _timer;
  String _shown = '';

  @override
  void initState() {
    super.initState();
    _sync(replay: true);
  }

  @override
  void didUpdateWidget(AppToastHost old) {
    super.didUpdateWidget(old);
    final replay =
        old.toastId != widget.toastId ||
        old.textNotice != widget.textNotice ||
        old.isOpen != widget.isOpen ||
        old.duration != widget.duration;
    if (replay) _sync(replay: true);
  }

  void _sync({required bool replay}) {
    _timer?.cancel();
    if (widget.isOpen) {
      _shown = widget.textNotice ?? '';
      if (replay) _ctrl.forward(from: 0);
      if (widget.duration > Duration.zero && widget.onClose != null) {
        _timer = Timer(widget.duration, () => widget.onClose?.call());
      }
    } else {
      _ctrl.reverse();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final inset = widget.useSafeArea
        ? MediaQuery.paddingOf(context).bottom
        : 0.0;
    return Positioned(
      left: AppSpacing.paddingContentsMd,
      right: AppSpacing.paddingContentsMd,
      bottom: AppSpacing.paddingScreenBottom + inset,
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (context, child) {
            final t = Curves.easeOut.transform(_ctrl.value);
            if (t == 0) return const SizedBox.shrink();
            return Opacity(
              opacity: t,
              child: Transform.translate(
                offset: Offset(0, 8 * (1 - t)),
                child: child,
              ),
            );
          },
          child: AppToast(textNotice: _shown),
        ),
      ),
    );
  }
}
