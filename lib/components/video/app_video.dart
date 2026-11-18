import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';
import '../toggle/app_toggle.dart'
    show AppToggleDefault, AppToggleDefaultSize, AppToggleOnOff;

/// FS 영상 — Figma Video 페이지 (2165:9183).
///
/// - videoScreen (2165:9351) — 360 × 360 영상 판. state Default(멈춤 — 가운데 ▶ · 동시영상 토글) |
///   Pause(재생 중 — 가운데 ❚❚ · 오른쪽 위 그리기도구 · 배속 · 아래 slider)
/// - videoSlider (2165:9584) — 폭 324 · 높이 16. 트랙 4 contents/tertiary · 진행 contents/brand · 손잡이 16
/// - videoDrawingTools (2165:9380) — 도구 5개(46 · 간격 20 · 좌우 8). state Default | Color | Line | Circle | Square | Degree
/// - videoPlayer (2165:9373) — ▶/❚❚ 24 → 18 → 막대(트랙 contents/secondary). state Default | Pause
///
/// 아이콘 · 글자가 흰색이라 영상(어두운 바탕) 위에 둔다.
/// 에셋: assets/app/video/ (videoScreenPlay · videoScreenPause · videoControl* · draw* · videoSample.jpg)

const _dir = 'assets/app/video';

ColorFilter _tint(Color c) => ColorFilter.mode(c, BlendMode.srcIn);

/// bold/c2 — 10 · 줄 높이 1
const _c2 = TextStyle(
  leadingDistribution: TextLeadingDistribution.even,
  fontFamily: AppTypography.family,
  fontSize: 10,
  fontWeight: FontWeight.w700,
  height: 1,
);

/// Figma state — Default(멈춤: ▶ 보임) | Pause(재생 중: ❚❚ 보임)
enum AppVideoState { default_, pause }

/// videoSlider — 높이 16 · 트랙 4 radius 2. 진행 contents/brand · 손잡이 16 contents/brand.
/// [bare] 면 videoPlayer 안 막대 — 트랙 contents/secondary · 손잡이 없음
class AppVideoSlider extends StatelessWidget {
  const AppVideoSlider({
    super.key,
    this.value = 199 / 324,
    this.onChanged,
    this.bare = false,
    this.semanticsLabel = '재생 위치',
    this.valueText,
  });

  /// 재생 위치 0 ~ 1 (개발 추가)
  final double value;
  final ValueChanged<double>? onChanged;
  final bool bare;
  final String semanticsLabel;
  final String? valueText;

  @override
  Widget build(BuildContext context) {
    final v = value.clamp(0.0, 1.0);
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        void seek(Offset p) => onChanged?.call((p.dx / w).clamp(0.0, 1.0));
        return Semantics(
          slider: true,
          label: semanticsLabel,
          value: valueText ?? '${(v * 100).round()}%',
          increasedValue: '${((v + 0.05).clamp(0.0, 1.0) * 100).round()}%',
          decreasedValue: '${((v - 0.05).clamp(0.0, 1.0) * 100).round()}%',
          onIncrease: onChanged == null
              ? null
              : () => onChanged!((v + 0.05).clamp(0.0, 1.0)),
          onDecrease: onChanged == null
              ? null
              : () => onChanged!((v - 0.05).clamp(0.0, 1.0)),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (d) => seek(d.localPosition),
            onHorizontalDragUpdate: (d) => seek(d.localPosition),
            child: SizedBox(
              height: 16,
              width: w,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 6,
                    height: 4,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: bare
                            ? AppColors.contentsSecondary
                            : AppColors.contentsTertiary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 6,
                    height: 4,
                    width: w * v,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.contentsBrand,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  if (!bare)
                    Positioned(
                      left: w * v - 8,
                      top: 0,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: AppColors.contentsBrand,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// videoPlayer — ▶/❚❚ 24 → 간격 18 → 막대(flex). 아이콘 흰색
class AppVideoPlayer extends StatelessWidget {
  const AppVideoPlayer({
    super.key,
    this.state = AppVideoState.default_,
    this.value = 167 / 282,
    this.onToggle,
    this.onSeek,
    this.valueText,
  });

  final AppVideoState state;
  final double value;

  /// ▶ / ❚❚ 를 누르면 (개발 추가)
  final VoidCallback? onToggle;
  final ValueChanged<double>? onSeek;
  final String? valueText;

  @override
  Widget build(BuildContext context) {
    final playing = state == AppVideoState.pause;
    return Row(
      children: [
        Semantics(
          button: true,
          label: playing ? '일시 정지' : '재생',
          child: GestureDetector(
            onTap: onToggle,
            child: SvgPicture.asset(
              playing
                  ? '$_dir/videoControlPause.svg'
                  : '$_dir/videoControlPlay.svg',
              width: 24,
              height: 24,
              colorFilter: _tint(AppColors.contentsWhite),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.paddingGlobal),
        Expanded(
          child: AppVideoSlider(
            bare: true,
            value: value,
            onChanged: onSeek,
            valueText: valueText,
          ),
        ),
      ],
    );
  }
}

/// Figma state — Default | Color(색 고르는 중) | Line | Circle | Square | Degree
enum AppDrawingTool { default_, color, line, circle, square, degree }

/// 색상 — 시안 기본 초록 + 팔레트 3색(빨강 · 파랑 · 노랑)
const appDrawingColors = [
  Color(0xFF22BB5F),
  Color(0xFFFA5E4C),
  Color(0xFF0094FF),
  Color(0xFFFFDC00),
];

/// videoDrawingTools — 색상 · 직선 · 원형 · 사각형 · 각도. 간격 gap/container/sm 20 · 좌우 8.
/// 도구 폭 46 · 아이콘 24 → 4 → 글자 bold/c2 10. 고르면 흰색, 아니면 contents/secondary.
/// Color 면 다른 색 3개가 위로 펼쳐진다(지름 20 · 간격 18) — 펼친 팔레트는 위로 넘친다(clip 없음)
class AppVideoDrawingTools extends StatelessWidget {
  const AppVideoDrawingTools({
    super.key,
    this.state = AppDrawingTool.default_,
    this.color = const Color(0xFF22BB5F),
    this.onChanged,
    this.onColorChanged,
  });

  final AppDrawingTool state;

  /// 지금 색 (개발 추가)
  final Color color;
  final ValueChanged<AppDrawingTool>? onChanged;
  final ValueChanged<Color>? onColorChanged;

  static const _tools = [
    (AppDrawingTool.line, '직선', 'drawLine'),
    (AppDrawingTool.circle, '원형', 'drawCircle'),
    (AppDrawingTool.square, '사각형', 'drawSquare'),
    (AppDrawingTool.degree, '각도', 'drawDegree'),
  ];

  Widget _tool({
    required bool on,
    required String label,
    required Widget icon,
    required VoidCallback onTap,
  }) {
    final c = on ? AppColors.contentsWhite : AppColors.contentsSecondary;
    return Semantics(
      button: true,
      selected: on,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 46,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              icon,
              const SizedBox(height: AppSpacing.gapContentsSm),
              Text(
                label,
                style: _c2.copyWith(color: c, shadows: AppShadow.overlay),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final others = appDrawingColors.where((c) => c != color).take(3).toList();
    Widget swatch(Color c, {double size = 20}) => Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: c, shape: BoxShape.circle),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingContentsXs,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              _tool(
                on: state == AppDrawingTool.color,
                label: '색상',
                icon: SizedBox(
                  width: 24,
                  height: 24,
                  child: Center(child: swatch(color)),
                ),
                onTap: () => onChanged?.call(
                  state == AppDrawingTool.color
                      ? AppDrawingTool.default_
                      : AppDrawingTool.color,
                ),
              ),
              if (state == AppDrawingTool.color)
                Positioned(
                  left: 13,
                  bottom: 57,
                  child: Column(
                    children: [
                      for (var i = 0; i < others.length; i++) ...[
                        if (i > 0) const SizedBox(height: 18),
                        Semantics(
                          button: true,
                          label: '색 ${i + 1}',
                          child: GestureDetector(
                            onTap: () => onColorChanged?.call(others[i]),
                            child: swatch(others[i]),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
            ],
          ),
          for (final t in _tools) ...[
            const SizedBox(width: AppSpacing.gapContainerSm),
            _tool(
              on: state == t.$1,
              label: t.$2,
              icon: SvgPicture.asset(
                '$_dir/${t.$3}.svg',
                width: 24,
                height: 24,
                colorFilter: _tint(
                  state == t.$1
                      ? AppColors.contentsWhite
                      : AppColors.contentsSecondary,
                ),
              ),
              onTap: () => onChanged?.call(
                state == t.$1 ? AppDrawingTool.default_ : t.$1,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// videoScreen — 정사각(시안 360) · 영상 꽉 채움.
/// Default: 가운데 ▶ 42 · 오른쪽 18 · 아래 20 에 동시영상 bold/h4 + 토글 Sm(간격 10).
/// Pause: 가운데 ❚❚ 42 · 위 · 오른쪽 20 에 그리기도구 · 배속(간격 30) · 아래 20 · 좌우 18 에 slider
class AppVideoScreen extends StatelessWidget {
  const AppVideoScreen({
    super.key,
    this.state = AppVideoState.default_,
    this.media,
    this.hasMulti = true,
    this.multi = true,
    this.onMultiChanged,
    this.hasDrawing = true,
    this.hasSpeed = true,
    this.speedText = '0.5배속',
    this.hasSlider = true,
    this.value = 199 / 324,
    this.onToggle,
    this.onDraw,
    this.onSpeed,
    this.onSeek,
  });

  final AppVideoState state;

  /// 영상 자리 — 비우면 시안 사진. 실제 앱은 VideoPlayer 위젯을 넣는다 (개발 추가)
  final Widget? media;
  final bool hasMulti;
  final bool multi;
  final ValueChanged<bool>? onMultiChanged;
  final bool hasDrawing;
  final bool hasSpeed;
  final String speedText;
  final bool hasSlider;
  final double value;
  final VoidCallback? onToggle;
  final VoidCallback? onDraw;
  final VoidCallback? onSpeed;
  final ValueChanged<double>? onSeek;

  Widget _control(String icon, String label, VoidCallback? onTap) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            '$_dir/$icon.svg',
            width: 24,
            height: 24,
            colorFilter: _tint(AppColors.contentsWhite),
          ),
          const SizedBox(height: AppSpacing.gapContentsSm),
          Text(
            label,
            style: _c2.copyWith(
              color: AppColors.contentsWhite,
              shadows: AppShadow.overlay,
            ),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final playing = state == AppVideoState.pause;
    return AspectRatio(
      aspectRatio: 1,
      child: ClipRect(
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: AppRawColors.gray900),
            // 시안 사진 — 위 78 을 잘라 아래쪽을 보인다
            media ??
                Image.asset(
                  '$_dir/videoSample.jpg',
                  fit: BoxFit.cover,
                  alignment: const Alignment(0, 0.28),
                ),
            Center(
              child: Semantics(
                button: true,
                label: playing ? '일시 정지' : '재생',
                child: GestureDetector(
                  onTap: onToggle,
                  child: SvgPicture.asset(
                    playing
                        ? '$_dir/videoScreenPause.svg'
                        : '$_dir/videoScreenPlay.svg',
                    width: 42,
                    height: 42,
                    colorFilter: _tint(AppColors.contentsWhite),
                  ),
                ),
              ),
            ),
            if (!playing && hasMulti)
              Positioned(
                right: AppSpacing.paddingGlobal,
                bottom: AppSpacing.gapContainerSm,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '동시영상',
                      style: AppTypography.boldH4.copyWith(
                        color: AppColors.contentsWhite,
                        shadows: AppShadow.overlay,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gapContentsXl),
                    AppToggleDefault(
                      size: AppToggleDefaultSize.sm,
                      state: multi ? AppToggleOnOff.on : AppToggleOnOff.off,
                      onChange: (n) =>
                          onMultiChanged?.call(n == AppToggleOnOff.on),
                    ),
                  ],
                ),
              ),
            if (playing && (hasDrawing || hasSpeed))
              Positioned(
                top: AppSpacing.gapContainerSm,
                right: AppSpacing.gapContainerSm,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (hasDrawing)
                      _control('videoControlDraw', '그리기도구', onDraw),
                    if (hasDrawing && hasSpeed)
                      const SizedBox(width: AppSpacing.gapContainerMd),
                    if (hasSpeed)
                      _control('videoControlSpeed', speedText, onSpeed),
                  ],
                ),
              ),
            if (playing && hasSlider)
              Positioned(
                left: AppSpacing.paddingGlobal,
                right: AppSpacing.paddingGlobal,
                bottom: AppSpacing.gapContainerSm,
                child: AppVideoSlider(value: value, onChanged: onSeek),
              ),
          ],
        ),
      ),
    );
  }
}
