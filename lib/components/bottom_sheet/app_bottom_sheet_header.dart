import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// 바텀시트 상단 영역.
///
/// **변수명은 디자인 콘솔(Figma 변형 속성)을 그대로 따른다.**
/// 디자이너와 개발이 같은 이름을 쓰기로 해서, 예전의 Flutter 전용 이름
/// (`thin`/`title`/`titleTwoLine`, `onClose`) 은 버렸다.
///
/// 시안이 헤더를 두 컴포넌트로 나눠 놓은 상태라 값이 갈린다.
///   A계열 `BottomsheetHandle` (세트 924:2520) — 좌우 20, 토큰 사용, 핸들바 없음
///   B계열 `Bottomsheet`       (924:2202, 레이어명 'bottomsheet - 작업') — 좌우 24, raw 값, 핸들바 있음
///
/// 가이드 문구가 "하단 버튼 제외 헤더, 콘텐츠의 좌우 Margin 20" 이라
/// **좌우는 20 으로 통일**했다. B계열의 24 는 검수 리포트의 '확인 필요' 로 올린다.
/// (핸들바는 중앙 정렬이라 좌우 값이 결과에 영향을 주지 않는다)

/// 디자인 콘솔 `headerType`.
enum AppBottomSheetHeaderType {
  /// 핸들바만. 노드 `924:2935`
  handle,

  /// 타이틀 행을 가진 헤더. 노드 `924:2873` · `924:2886`
  header,
}

/// 디자인 콘솔 `titleAlign`.
enum AppBottomSheetTitleAlign {
  /// 타이틀 좌측. `hasBtnR` 를 끄면 타이틀이 2줄까지 늘어난다(h 82).
  left,

  /// 타이틀 중앙 고정 (h 42). 좌측에 `hasBtnL` 텍스트 버튼이 붙는다.
  center,
}

class AppBottomSheetHeader extends StatelessWidget {
  const AppBottomSheetHeader({
    super.key,
    this.headerType = AppBottomSheetHeaderType.header,
    this.hasHandlebar = true,
    this.titleAlign = AppBottomSheetTitleAlign.left,
    this.titleText,
    this.hasBtnL = false,
    this.leftBtnText,
    this.hasBtnR = true,
    this.handlebarOverlay = true,
    this.onBtnL,
    this.onBtnR,
  });

  /// 디자인 콘솔 `headerType`
  final AppBottomSheetHeaderType headerType;

  /// 디자인 콘솔 `hasHandlebar` — Thin 드래그 핸들 바 표시. handle·header 공통.
  final bool hasHandlebar;

  /// 디자인 콘솔 `titleAlign`
  final AppBottomSheetTitleAlign titleAlign;

  /// 디자인 콘솔 `titleText`. null 이면 타이틀 행 자체가 없다(빈 헤더 h 20).
  final String? titleText;

  /// 디자인 콘솔 `hasBtnL` — 좌측 ButtonTextUnderline 표시
  final bool hasBtnL;

  /// 디자인 콘솔 `leftBtnText`
  final String? leftBtnText;

  /// 디자인 콘솔 `hasBtnR` — 우측 appbar/close(icon/md 24px) 표시
  final bool hasBtnR;

  /// 개발 추가 — 디자인에는 표시 여부만 있고 동작이 없다.
  final VoidCallback? onBtnL;

  /// 개발 추가 — 위와 같음. `hasBtnR` 로 켠 닫기 버튼의 동작.
  final VoidCallback? onBtnR;

  /// 개발 추가 — 핸들바가 높이를 차지하는 방식.
  ///
  /// `true`(기본, 4차 시안·디자인 콘솔과 동일):
  ///   handle 케이스 → 높이 20 블록, 바를 세로 중앙(8~12)에.
  ///   header 케이스 → 바가 높이를 차지하지 않고 상단 여백 14 위에 겹쳐 그려짐(14~18).
  ///   헤더 전체 = 14 + 16 + 26 = 56.
  /// `false`(3차 시안 `bottomsheet - 작업` 924:2202):
  ///   케이스와 무관하게 12 + 4 + 24 = 40 블록이 높이를 차지. 헤더 전체 82.
  final bool handlebarOverlay;

  /// 시안 좌우 마진. 가이드 문구 기준 20.
  static const horizontalPadding = 20.0; // padding/container/bottom-sheet

  /// 핸들바 실측 — 54×4, `#ECEFF1`, **양끝 반원**. 상단에서 12px 지점.
  /// Figma 노드는 50×0 에 stroke 4 라 높이가 0 으로 잡힌다(헤더 40 = 14 + 0 + 26).
  /// 여기서는 12 + 4 + 24 = 40 으로 같은 결과를 만든다.
  ///
  /// 시안 SVG(`924:2203`)는 `M2 2H52 stroke-width=4 stroke-linecap="round"` —
  /// round cap 이라 좌우 끝이 반원이다. 각진 사각형으로 두면 끝이 다르다.
  static const _handleWidth = 54.0;
  static const _handleHeight = 4.0;

  /// 3차 핸들바 영역 높이 (12 + 4 + 24). `handlebarOverlay: false` 일 때만 쓴다.
  static const _handleBarHeight = 40.0;

  /// 4차 handle 케이스 블록 높이 — Figma `bottomsheet/handle`(3522:4980) barSize=Handle 38
  /// (위 12 · 바 4 · 아래 22). 콘솔 `h-[38px]` + 바 `top-[12px]` 와 동일.
  static const _handleBlockHeight = 38.0;

  /// handle 케이스 바 위치 — 블록 위에서 12.
  static const _handleBlockBarTop = 12.0;

  /// 4차 header 케이스 — 바가 상단 여백(14) 안에 겹쳐 그려지는 위치.
  /// 콘솔 HandleBar(h-0 · 바 -top-0.5)처럼 바 중심이 14 에 오도록 12~16.
  static const _handleOverlayTop = 12.0;

  /// 핸들바도 타이틀도 없는 빈 헤더. 시안 `924:2891`
  static const _emptyHeight = 20.0;

  bool get _hasTitleRow => titleText != null;

  bool get _showsTitleRow =>
      headerType == AppBottomSheetHeaderType.header && _hasTitleRow;

  /// 핸들바 막대 하나. 54×4, 양끝 반원.
  Widget _buildBar() {
    return const SizedBox(
      width: _handleWidth,
      height: _handleHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.borderPrimary,
          // stroke-linecap="round" — 두께 4 의 반인 2 가 곧 반지름
          borderRadius: BorderRadius.all(Radius.circular(_handleHeight / 2)),
        ),
      ),
    );
  }

  /// 4차 handle 케이스 — 높이 38, 바는 위에서 12(12~16).
  /// 핸들바 없는 Thin(20, 여백만)은 아래 build 의 빈 상자가 맡는다.
  Widget _buildHandleBlock() {
    return SizedBox(
      width: double.infinity,
      height: _handleBlockHeight,
      child: Padding(
        padding: const EdgeInsets.only(top: _handleBlockBarTop),
        child: Align(alignment: Alignment.topCenter, child: _buildBar()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surfacePrimary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 3차 방식: 케이스와 무관하게 40 블록
          if (hasHandlebar && !handlebarOverlay) _buildHandlebar(),
          // 4차 방식: 타이틀 행이 없으면 20 블록, 있으면 타이틀 행 위에 겹쳐 그린다
          if (hasHandlebar && handlebarOverlay && !_showsTitleRow)
            _buildHandleBlock(),
          if (_showsTitleRow) _buildTitleRow(),
          // 핸들바도 타이틀 행도 없으면(handle Thin 포함) 상단 radius 만 있는 빈 상자 20.
          // handle 케이스는 titleText 가 넘어와도 타이틀 행을 그리지 않으므로 _showsTitleRow 로 본다.
          if (!hasHandlebar && !_showsTitleRow)
            const SizedBox(width: double.infinity, height: _emptyHeight),
        ],
      ),
    );
  }

  /// 3차 방식 핸들바 — 40 블록(12 + 4 + 24)이 높이를 차지한다.
  Widget _buildHandlebar() {
    return SizedBox(
      width: double.infinity,
      height: _handleBarHeight,
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Align(alignment: Alignment.topCenter, child: _buildBar()),
      ),
    );
  }

  /// 타이틀 행 — pt 14 + (Title 행 pt 16 + 텍스트 26/줄).
  /// 1줄이면 14+16+26 = 56, 2줄이면 14+16+52 = 82 로 시안 높이와 맞는다.
  /// `handlebarOverlay` 면 바는 상단 여백 14 안(14~18)에 겹쳐 그려져 높이를 더하지 않고,
  /// 3차 방식(`handlebarOverlay: false`)이면 그 40 이 위에 더해진다.
  Widget _buildTitleRow() {
    // 3차 방식 핸들바가 이미 위쪽 여백을 만들었으면 14 를 또 주지 않는다.
    final legacyHandle = hasHandlebar && !handlebarOverlay;
    final row = Padding(
      padding: EdgeInsets.only(
        top: legacyHandle ? 0 : AppSpacing.paddingContentsLg,
        left: horizontalPadding,
        right: horizontalPadding,
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: AppSpacing.paddingContentsXl),
        child: switch (titleAlign) {
          AppBottomSheetTitleAlign.left => _buildLeftAligned(),
          AppBottomSheetTitleAlign.center => _buildCenterAligned(),
        },
      ),
    );
    if (!hasHandlebar || !handlebarOverlay) return row;
    // 4차 방식 — 콘솔 HandleBar(h-0, absolute top-0)와 같이 여백 위에 겹친다.
    // passthrough: 행이 Column stretch 의 폭 제약을 그대로 받게 한다(loose 면 행이 내용 폭으로 줄어든다).
    return Stack(
      fit: StackFit.passthrough,
      children: [
        row,
        Positioned(
          top: _handleOverlayTop,
          left: 0,
          right: 0,
          child: Center(child: _buildBar()),
        ),
      ],
    );
  }

  /// titleAlign=left — 타이틀이 좌측, 우측에 닫기.
  /// hasBtnR 를 끄면 타이틀이 2줄까지 늘어난다(시안 `924:2886`, h 82).
  Widget _buildLeftAligned() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            titleText ?? '',
            maxLines: hasBtnR ? 1 : 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.boldH2.copyWith(
              color: AppColors.contentsPrimary,
            ),
          ),
        ),
        if (hasBtnR) ...[
          const SizedBox(width: AppSpacing.gapContents2xl),
          _CloseIcon(onTap: onBtnR),
        ],
      ],
    );
  }

  /// titleAlign=center — 타이틀을 가운데 고정(h 42), 좌측에 텍스트 버튼.
  Widget _buildCenterAligned() {
    // 콘솔 `h-[42px] pt-16` 은 pt 를 포함한 높이 — 바깥 _buildTitleRow 가 이미 pt 16 을 주므로
    // 여기는 글자 행 26 만. (42 로 두면 헤더가 72 가 되어 콘솔 56 보다 16 커진다)
    // width 를 명시하지 않으면 loose 제약에서 Stack 이 글자 폭으로 줄어 타이틀이 좌측에 붙는다.
    return SizedBox(
      height: 26,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            titleText ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.boldH2.copyWith(
              color: AppColors.contentsPrimary,
            ),
          ),
          if (hasBtnL)
            Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: onBtnL,
                behavior: HitTestBehavior.opaque,
                // Figma ButtonTextUnderline 은 **underline=false** variant 다.
                // 이름에 Underline 이 있다고 밑줄을 그으면 시안과 다르다.
                // bold/h6 (14/20/-0.2) · contents/secondary.
                child: Text(
                  leftBtnText ?? '',
                  style: AppTypography.boldH6.copyWith(
                    color: AppColors.contentsSecondary,
                  ),
                ),
              ),
            ),
          if (hasBtnR)
            Align(
              alignment: Alignment.centerRight,
              child: _CloseIcon(onTap: onBtnR),
            ),
        ],
      ),
    );
  }
}

/// appbar/close — App Bar 와 같은 SVG 에셋(`assets/app/appbar/appbarClose.svg`, 콘솔 appbarClose.svg 와 동일 원본).
/// 색은 `content-secondary`(#6C7883). 이전엔 CustomPaint 로 그렸는데 strokeWidth 에 핸들바 두께(4)를
/// 잘못 써서 선이 2배 굵게 나왔다(Willow 지적) — 에셋을 그대로 쓰면 콘솔과 글리프가 같다.
class _CloseIcon extends StatelessWidget {
  const _CloseIcon({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 24,
        height: 24,
        child: SvgPicture.asset(
          'assets/app/appbar/appbarClose.svg',
          colorFilter: const ColorFilter.mode(
            AppColors.contentsSecondary,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
