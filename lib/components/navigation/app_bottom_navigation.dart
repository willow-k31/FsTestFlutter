import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 바텀 내비게이션 — Figma `navigation (2163:4006)` + 모션 `motion-bounce (3897:2236)`.
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
///
///   디자인 변수 : Selected(home|report|map|video)
///   개발 추가   : onChange · onQrTap
///
/// 모션 — appMotion.ts 와 동일 키프레임 (시간 값은 콘솔 결정치):
///   크기 24 → 22(60ms, 누른 채 유지) → 36(150ms) → 20(120ms) → 24(120ms)
///   scale [1, 0.917, 1.5, 0.833, 1] · 구간 easeOut·easeOut·easeInOut·easeOut
///   누른 탭은 채운 아이콘으로 먼저 바뀌고, 취소(밖으로 드래그)하면 원래대로.
enum AppBottomNavigationTab { home, report, map, video }

class AppBottomNavigation extends StatefulWidget {
  const AppBottomNavigation({
    super.key,
    this.selected = AppBottomNavigationTab.home,
    this.onChange,
    this.onQrTap,
  });

  /// 디자인 콘솔 `Selected`
  final AppBottomNavigationTab selected;
  final ValueChanged<AppBottomNavigationTab>? onChange;
  final VoidCallback? onQrTap;

  @override
  State<AppBottomNavigation> createState() => _AppBottomNavigationState();
}

class _AppBottomNavigationState extends State<AppBottomNavigation>
    with SingleTickerProviderStateMixin {
  static const _tabs = [
    (AppBottomNavigationTab.home, '홈', 'home'),
    (AppBottomNavigationTab.report, '리포트', 'report'),
    (AppBottomNavigationTab.map, '매장찾기', 'pin'),
    (AppBottomNavigationTab.video, '스윙영상', 'video'),
  ];

  /// 눌러 유지 중인 탭 — 채운 아이콘 + 0.917 크기
  AppBottomNavigationTab? _pressed;

  /// 모션이 걸린 탭 (release/full 바운스)
  AppBottomNavigationTab? _animating;

  late final AnimationController _controller;
  Animation<double> _scale = const AlwaysStoppedAnimation(1);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// 손을 떼 선택될 때 — 0.917 → 1.5 → 0.833 → 1 (390ms)
  static final _releaseSequence = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween(
        begin: AppMotion.bouncePressScale,
        end: AppMotion.bouncePeakScale,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: AppMotion.bounceUpMs.toDouble(),
    ),
    TweenSequenceItem(
      tween: Tween(
        begin: AppMotion.bouncePeakScale,
        end: AppMotion.bounceDipScale,
      ).chain(CurveTween(curve: Curves.easeInOut)),
      weight: AppMotion.bounceDownMs.toDouble(),
    ),
    TweenSequenceItem(
      tween: Tween(
        begin: AppMotion.bounceDipScale,
        end: 1.0,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: AppMotion.bounceSettleMs.toDouble(),
    ),
  ]);

  void _pressIn(AppBottomNavigationTab tab) {
    if (tab == widget.selected) return;
    setState(() => _pressed = tab);
    _animating = tab;
    _scale = Tween(
      begin: 1.0,
      end: AppMotion.bouncePressScale,
    ).chain(CurveTween(curve: Curves.easeOut)).animate(_controller);
    _controller
      ..duration = const Duration(milliseconds: AppMotion.bouncePressMs)
      ..forward(from: 0);
  }

  void _pressCancel(AppBottomNavigationTab tab) {
    if (_pressed != tab) return;
    setState(() => _pressed = null);
    _scale = Tween(
      begin: _scale.value,
      end: 1.0,
    ).chain(CurveTween(curve: Curves.easeOut)).animate(_controller);
    _controller
      ..duration = const Duration(milliseconds: AppMotion.bouncePressMs)
      ..forward(from: 0);
  }

  void _select(AppBottomNavigationTab tab) {
    final fromPress = _pressed == tab;
    setState(() => _pressed = null);
    widget.onChange?.call(tab);
    if (tab == widget.selected) return;
    _animating = tab;
    _scale = _releaseSequence.animate(_controller);
    _controller
      ..duration = const Duration(milliseconds: AppMotion.bounceReleaseMs)
      ..forward(from: fromPress ? 0 : 0);
  }

  Widget _tab(
    (AppBottomNavigationTab, String, String) spec,
    bool looksSelected,
  ) {
    final (id, label, asset) = spec;
    final icon = SvgPicture.asset(
      'assets/app/nav/$asset${looksSelected ? 'Selected' : 'Default'}.svg',
      colorFilter: ColorFilter.mode(
        looksSelected ? AppColors.contentsPrimary : AppColors.contentsTertiary,
        BlendMode.srcIn,
      ),
    );
    return GestureDetector(
      onTapDown: (_) => _pressIn(id),
      onTapCancel: () => _pressCancel(id),
      onTap: () => _select(id),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // iconArea — 24 고정 자리, 모션은 안쪽 아이콘만 키운다(최대 1.5배=36)
              SizedBox(
                width: 24,
                height: 24,
                child: id == _animating
                    ? AnimatedBuilder(
                        animation: _controller,
                        builder: (_, __) =>
                            Transform.scale(scale: _scale.value, child: icon),
                      )
                    : icon,
              ),
              const SizedBox(height: AppSpacing.gapContentsMd),
              SizedBox(
                height: 11,
                child: Text(
                  label,
                  style: AppTypography.boldC2L13.copyWith(
                    height: 1.0,
                    color: looksSelected
                        ? AppColors.contentsPrimary
                        : AppColors.contentsSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool looks(AppBottomNavigationTab id) =>
        id == widget.selected || id == _pressed;

    // 상단선 0.5 는 Stack 맨 아래 층에 따로 그린다 — 콘솔 border-t-[0.5px] 처럼 안쪽 높이를 먹지 않고,
    // 바 위로 돌출한 QR 원이 선을 덮는다.
    // (decoration.border 는 1 이 58 안에서 자리를 차지해 아이콘·라벨이 1.5 아래로 밀렸고,
    //  foregroundDecoration 은 자식 위에 그려져 선이 QR 원을 가로질렀음)
    return SizedBox(
      height: 58 + AppStroke.thin,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned.fill(
            child: ColoredBox(color: AppColors.surfacePrimary),
          ),
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: AppStroke.thin,
            child: ColoredBox(color: AppColors.borderPrimary),
          ),
          // 콘솔 실측 — 선 0.5 + h 58(pt 2 · 콘텐츠 56) · 좌우 12
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 2 + AppStroke.thin, 12, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              // 콘솔 탭은 flex-col 상단 정렬 — 세로 중앙으로 두면 탭(53)이 56 안에서 1.5 내려간다
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final t in _tabs.sublist(0, 2)) _tab(t, looks(t.$1)),
                // 가운데 QR — 초록 원 46, 바 위로 6px 돌출, 흰 글리프 24
                GestureDetector(
                  onTap: widget.onQrTap,
                  behavior: HitTestBehavior.opaque,
                  child: SizedBox(
                    width: 56,
                    height: 56,
                    // 콘솔 `absolute -top-[6px]` — 칸 상단 기준 −6 (중앙 기준이 아니다)
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Transform.translate(
                        offset: const Offset(0, -6),
                        child: Container(
                          width: 46,
                          height: 46,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: AppColors.actionPrimary,
                            shape: BoxShape.circle,
                          ),
                          child: SvgPicture.asset(
                            'assets/app/nav/qrcode.svg',
                            width: 24,
                            height: 24,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                for (final t in _tabs.sublist(2)) _tab(t, looks(t.$1)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
