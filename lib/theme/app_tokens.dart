import 'package:flutter/material.dart';

/// FS 라이브러리 토큰 — 이름은 디자인 가이드(2027 Friends Screen Library) 변수 이름을 그대로 옮겼다.
///   `contents/primary` → AppColors.contentsPrimary · `gap/contents/md` → AppSpacing.gapContentsMd
///   `radius/xl` → AppRadius.xl · `bold/h4` → AppTypography.boldH4
/// Dart 예약어와 겹치는 이름은 끝에 `_` (stroke/default → AppStroke.default_).
/// 가이드에 없는 시안 원래 값은 AppRawColors 에 따로 모았다.
class AppColors {
  AppColors._();

  // ── background/* — 화면 바탕 ──
  static const backgroundPrimary = Color(0xFFFFFFFF);
  static const backgroundSecondary = Color(0xFFF6F8F9);
  static const backgroundInverse = Color(0xFF101214);
  static const backgroundBrand = Color(0xFF22BB5F);

  // ── surface/* — 시트 · 팝업 · 카드 · 바 같은 컴포넌트 바탕 ──
  static const surfacePrimary = Color(0xFFFFFFFF);
  static const surfaceSecondary = Color(0xFFF6F8F9);
  static const surfaceInverse = Color(0xFF101214);

  // ── contents/* — 글자 · 아이콘 ──
  static const contentsPrimary = Color(0xFF101214);
  static const contentsSecondary = Color(0xFF6C7883);
  static const contentsTertiary = Color(0xFFADB9C2);
  static const contentsWhite = Color(0xFFFFFFFF);
  static const contentsError = Color(0xFFFA5E4C);
  static const contentsBrand = Color(0xFF22BB5F);
  static const contentsBrandLight = Color(0xFF7AD69F);
  static const contentsBrandDisabled = Color(0xFFA7E4BF);
  static const contentsBrandMuted = Color(0xFFD3F1DF);
  static const contentsDimed = Color(0xFFD0D7DC);
  static const contentsMuted = Color(0xFFECEFF1);
  static const contentsMutedAlt = Color(0xFFF6F8F9); // 달력 내역 고른 날

  // ── border/* — 선 · 테두리 ──
  static const borderPrimary = Color(0xFFECEFF1);
  static const borderSecondary = Color(0xFFD0D7DC);
  static const borderTertiary = Color(0xFFADB9C2);
  static const borderMuted = Color(0xFFF6F8F9); // space 띠
  static const borderBrand = Color(0xFF22BB5F);
  static const borderBrandLight = Color(0xFF7AD69F);

  // ── action/* — 누르는 것의 바탕 ──
  static const actionPrimary = Color(0xFF22BB5F);
  static const actionPrimaryPress = Color(0xFF7AD69F);
  static const actionPrimaryDisabled = Color(0xFFD3F1DF);
  static const actionSecondary = Color(0xFFF6F8F9);
  static const actionSecondaryPress = Color(0xFFECEFF1);
  static const actionSecondaryAlt = Color(0xFFECEFF1);
  static const actionTertiary = Color(0xFFFFFFFF);
  static const actionSortDefault = Color(0xFFFFFFFF);
  static const actionSortSelected = Color(0xFF101214);

  // ── badge/* ──
  static const badgePrimary = Color(0xFF101214);
  static const badgeQ = Color(0xFF3E454B);
  static const badgeSecondary = Color(0xFF6C7883);
  static const badgeTertiary = Color(0xFFADB9C2);
  static const badgeMuted = Color(0xFFF6F8F9);
  static const badgeBrand = Color(0xFF22BB5F);
  static const badgeT1 = Color(0xFFFA5E4C);
  static const badgeKakaoY = Color(0xFFFFDE11);
  static const badgeKakaoB = Color(0xFF523E33);
  static const badgeG = Color(0xFF11A500);
  static const badgeR = Color(0xFF2F67D4);

  // ── score/* (스코어카드 셀 · 매치) ──
  static const scoreEagle = Color(0xFFFF9D88);
  static const scoreBirdie = Color(0xFFFFD9D0);
  static const scoreBogey = Color(0xFFADB9C2);
  static const scoreDoubleBogey = Color(0xFFD0D7DC);
  static const scoreAllSquare = Color(0xFF101214);
  static const scoreUp = Color(0xFFFA5E4C);
  static const scoreDown = Color(0xFF8CD6FF);

  // ── transparent/* — 겹쳐 까는 반투명 (Color.Primitive) ──
  static const transparentDim = Color(
    0x80101214,
  ); // gray/900 50% — 팝업 · 시트 뒤 딤(블러 없음)
  static const transparentToast = Color(0xCC555F67); // gray/600 80% — 토스트 바탕
  static const transparentReportCard01 = Color(0x66101214); // gray/900 40%
  static const transparentReportCard02 = Color(0x80101214); // gray/900 50%
  static const transparentReportCard03 = Color(0xCC101214); // gray/900 80%
  static const transparentThumbnailDim = Color(
    0x33101214,
  ); // gray/900 20% — 썸네일 위 어둡게
}

/// 시안이 Semantic 이 아니라 원시 색(Color.Primitive)을 바로 쓴 자리 — 이름은 원시 토큰 그대로(gray/700 → gray700).
/// 값이 같은 Semantic 이 있어도(gray300 = contentsTertiary 등) 쓰임이 달라 바꾸지 않는다. 웹도 같은 자리에 bg-app-* 원시 색을 쓴다.
/// (칩 색 변형 AppBadgeColor.grey700 등은 Figma 변형 값 이름이라 그대로 둔다)
class AppRawColors {
  AppRawColors._();

  static const gray700 = Color(0xFF3E454B); // 매치 ALL SQUARED 원
  static const gray800 = Color(0xFF272C30); // 다크 바탕 · 퍼트 글자
  static const primaryGreen400 = Color(0xFF7AD69F); // progressBar 바탕 Default
  static const gray300 = Color(0xFFADB9C2); // progressBar 바탕 Disabled
  static const gray900 = Color(0xFF101214); // progressBar 채움
  static const secondary1 = Color(0xFFFF9D88); // 달력 Rest dot1
  static const secondary4 = Color(0xFF8CD6FF); // 달력 Rest dot2
  static const primaryGreen900 = Color(0xFF188343); // 진행 예정 D-day
  // 기록분석 반원 그래프 조각 · 기록 줄 점 (11-27 시안 컬러 수정)
  static const functionalS2 = Color(0xFFFFD9D0);
  static const functionalS3 = Color(0xFFB4F6FF);
  static const functionalS4 = Color(0xFF8CD6FF);
  static const gray50 = Color(0xFFF6F8F9);
  static const gray200 = Color(0xFFD0D7DC); // 흰 점 테두리
  static const commonWhite = Color(0xFFFFFFFF);
  static const primaryGreen300 = Color(0xFFA7E4BF);
  static const primaryGreen600 = Color(0xFF22BB5F);
}

/// radius/*
class AppRadius {
  AppRadius._();

  static const none = 0.0;
  static const sm = 4.0;
  static const md = 8.0; // 버튼
  static const lg = 12.0;
  static const xl = 16.0; // 시트 상단 · 팝업
  static const full = 999.0; // 토글 필
}

/// gap/* · padding/* — 가이드 Spacing 이름 그대로 (gap = 요소 사이, padding = 안쪽 여백)
class AppSpacing {
  AppSpacing._();

  // ── gap/container/* ──
  static const gapContainerSm = 20.0;
  static const gapContainerMd = 30.0;
  static const gapContainerTitle = 20.0;

  // ── gap/contents/* ──
  static const gapContentsXs = 2.0;
  static const gapContentsSm = 4.0;
  static const gapContentsMd = 6.0;
  static const gapContentsLg = 8.0;
  static const gapContentsXl = 10.0;
  static const gapContents2xl = 12.0;
  static const gapContents3xl = 16.0;
  static const gapContentsValueText = 1.0; // 값과 단위 사이
  static const gapContentsSort = 10.0; // Sort Combination 칩 사이
  static const gapContentsCard = 10.0; // 카드 사이

  // ── padding/* ──
  static const paddingGlobal = 18.0;
  static const paddingScreenBottom = 40.0; // 콘텐츠 끝 — 스크롤 맨 아래 · 하단 내비 · 버튼 사이
  static const paddingContainerSm = 20.0;
  static const paddingContainerMd = 30.0;
  static const paddingContainerLg = 40.0;
  static const paddingContainerBottomSheet = 20.0; // 바텀시트 좌우
  static const paddingContainerBottomButton = 12.0; // 하단 버튼 위아래
  static const paddingPopupTop = 24.0;
  static const paddingPopupBottom = 18.0;
  static const paddingPopupContents = 6.0;

  // ── padding/contents/* ──
  static const paddingContents4xs = 2.0;
  static const paddingContents3xs = 4.0;
  static const paddingContents2xs = 6.0;
  static const paddingContentsXs = 8.0;
  static const paddingContentsSm = 10.0;
  static const paddingContentsMd = 12.0;
  static const paddingContentsLg = 14.0;
  static const paddingContentsXl = 16.0;
  static const paddingContents2xl = 20.0;
  static const paddingContents3xl = 24.0;

  // ── padding/card/* ──
  static const paddingCard2xs = 10.0;
  static const paddingCardXs = 12.0;
  static const paddingCardSm = 14.0;
  static const paddingCardMd = 16.0;
  static const paddingCardLg = 18.0;
  static const paddingCardXl = 20.0;
}

/// stroke/*
class AppStroke {
  AppStroke._();

  static const thin = 0.5; // dividerThin · iconRound 테두리
  static const default_ = 1.0; // 테두리
  static const divider = 1.0; // 구분선
  static const thick = 2.0;
  static const space = 12.0; // space 띠 (divider space)
}

/// icon/* — 아이콘 크기 (Size 컬렉션)
class AppSize {
  AppSize._();

  static const icon4xs = 12.0;
  static const icon3xs = 16.0;
  static const icon2xs = 18.0;
  static const iconXs = 20.0;
  static const iconSm = 22.0;
  static const iconMd = 24.0;
  static const iconLg = 30.0;
  static const iconXl = 36.0;
  static const icon2xl = 42.0;
  static const icon3xl = 60.0;
  static const icon4xl = 72.0;
}

/// Effect style — toast/background-blur (Figma 배경 흐림 10 = Flutter sigma 5)
class AppBlur {
  AppBlur._();

  static const toastBackground = 5.0;
}

/// Foundation motion — Motion & Easings 페이지 값 (콘솔 theme/appMotion.ts 와 동일)
/// 그림자 — Figma effect 스타일 shadow/* (Spacing&radius › Shadow 6389:4394). 색은 검정 하나, 불투명도로 진하기.
/// 상자 그림자는 BoxShadow 리스트(BoxDecoration.boxShadow), 글자 그림자는 Shadow 리스트(TextStyle.shadows).
/// 웹 tokens.css --shadow-* · --text-shadow-* 와 같은 값
class AppShadow {
  AppShadow._();

  /// shadow/sheet — 아래에서 올라오는 시트 · 패널 상단 (0 -4 30 · 10%)
  static const sheet = [
    BoxShadow(color: Color(0x1A000000), offset: Offset(0, -4), blurRadius: 30),
  ];

  /// shadow/floating — 지도 위 떠 있는 버튼 · 현재 위치 버튼 (0 2 15 · 15%)
  static const floating = [
    BoxShadow(color: Color(0x26000000), offset: Offset(0, 2), blurRadius: 15),
  ];

  /// shadow/dropdown — 칩 · 버튼 아래로 펼치는 목록, 스코어카드 팀원 목록 (0 4 14 · 6%, R&D 1177:56768)
  static const dropdown = [
    BoxShadow(color: Color(0x0F000000), offset: Offset(0, 4), blurRadius: 14),
  ];

  /// shadow/knob-off — 토글 손잡이 Off (0 0 6 · 5%)
  static const knobOff = [BoxShadow(color: Color(0x0D000000), blurRadius: 6)];

  /// shadow/knob-on — 토글 손잡이 On (0 0 6 · 20%)
  static const knobOn = [BoxShadow(color: Color(0x33000000), blurRadius: 6)];

  /// shadow/text-image — 사진 · 썸네일 위 글자 (0 4 4 · 30%)
  static const textImage = [
    Shadow(color: Color(0x4D000000), offset: Offset(0, 4), blurRadius: 4),
  ];

  /// shadow/overlay — 영상 위 아이콘 · 글자 · 버튼 (0 0 6 · 30%)
  static const overlay = [Shadow(color: Color(0x4D000000), blurRadius: 6)];
}

/// motion-ripple(버튼 · 카드 눌림) 색 — 브랜드 바탕은 action/primary-press, 밝은 바탕(흰색 · 회색 버튼 · 카드)은 action/secondary-press,
/// 카카오(노랑) 버튼만 gray/900 10%(토큰 대기). 웹 theme/appMotion.ts APP_RIPPLE 과 같은 값.
/// 시간은 InkRipple 그대로 — 누르는 동안 1s 에 걸쳐 퍼짐 · 뗀 뒤 225ms 에 마저 퍼지고 375ms 에 사라짐(웹 rippleAt 이 같은 계산)
class AppRipple {
  AppRipple._();

  static const onBrand = AppColors
      .actionPrimaryPress; // 브랜드 바탕(action/primary) — action/primary-press (디자인 결정 11-13)
  static const onLight = AppColors
      .actionSecondaryPress; // 밝은 바탕(흰색 · 회색 버튼 · 카드) — action/secondary-press (디자인 결정 11-13)
  static const onKakao = Color(0x1A101214); // 카카오(노랑) 버튼 — gray/900 10%(토큰 대기)
}

class AppMotion {
  AppMotion._();

  /// motion-spring — 토글(Contents) 고른 칸
  static const springMass = 1.0;
  static const springStiffness = 400.0;
  static const springDamping = 24.0;

  /// motion-switch(4057:5549) — 끝에 닿음(+2) 150ms → 되돌아옴(-2) 100ms → 제자리 50ms, ease-in-out
  static const switchOverMs = 150;
  static const switchBackMs = 100;
  static const switchRestMs = 50;
  static const switchOvershoot = 2.0;

  /// motion-bounce(3897:2236) — 바텀 내비 아이콘 24 → 22 → 36 → 20 → 24 (콘솔 APP_BOUNCE 와 동일)
  /// 누르면 60ms 에 22 로 줄어 멈춤, 손을 떼면 150 → 120 → 120ms 로 튄 뒤 제자리
  static const bouncePressMs = 60;
  static const bounceUpMs = 150;
  static const bounceDownMs = 120;
  static const bounceSettleMs = 120;
  static const bounceReleaseMs =
      bounceUpMs + bounceDownMs + bounceSettleMs; // 390
  static const bouncePressScale = 22 / 24;
  static const bouncePeakScale = 36 / 24;
  static const bounceDipScale = 20 / 24;

  /// motion-fast — 색 · 그림자처럼 스프링이 아닌 것, 토스트 나타남 · 사라짐. 200ms ease-out(웹 motion easeOut 과 같은 곡선)
  static const fastMs = 200;
  static const fastCurve = Curves.easeOut;

  /// 색 전환 — motion-fast 와 같다(예전 이름, 컴포넌트가 쓰고 있어 남겨 둔다)
  static const colorMs = fastMs;

  /// motion-smooth — 스코어카드 접기/펼치기 350ms
  static const smoothMs = 350;
  static const smoothCurve = Cubic(0.16, 1, 0.3, 1);
}

/// 글자 토큰 — Spoqa Han Sans Neo. 이름은 가이드 그대로(bold/h4 → boldH4, medium/h7 → mediumH7).
/// 가이드와 줄 높이가 다른 자리는 끝에 L+줄높이(px)를 붙였다 — mediumH7L20 = medium/h7 · 줄 높이 20
class AppTypography {
  /// FS 라이브러리 서체. 토큰마다 명시한다 — DefaultTextStyle/AnimatedDefaultTextStyle 로
  /// 스타일을 "교체"하는 자리에서는 ThemeData.fontFamily 가 전달되지 않아 Roboto 로 그려졌다.
  static const family = 'SpoqaHanSansNeo';

  AppTypography._();

  static const boldH2 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 26 / 18,
    letterSpacing: -0.2,
  );

  static const boldH4 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 24 / 16,
    letterSpacing: -0.3,
  );

  /// 가이드 bold/h6 — 좌측 텍스트 버튼(ButtonTextUnderline) 검수 결과 반영
  static const boldH6 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 20 / 14,
    letterSpacing: -0.2,
  );

  /// 가이드 regular/h3 — 컨테이너 카운트 (18, lh 1)
  static const regularH3L18 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 1.0,
    letterSpacing: -0.2,
  );

  /// 가이드 regular/h8 — 팝업 설명·컨테이너 서브텍스트 (14/20)
  static const regularH8 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    letterSpacing: -0.2,
  );

  /// medium/h7 · 줄 높이 20 — 가이드 행간 1.25(17.5)와 다르다. 토글 라벨
  static const mediumH7L20 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    letterSpacing: -0.2,
  );

  /// 가이드 medium/h7 lh18 — 컨테이너 서브텍스트
  static const mediumH7L18 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 18 / 14,
    letterSpacing: -0.2,
  );

  /// 가이드 bold/c2 (10/13) — 배지·내비 라벨
  static const boldC2L13 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 13 / 10,
    letterSpacing: 0,
  );

  /// 가이드 regular/c3 (10/13) — multiText 배지 조각
  static const regularC3L13 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 13 / 10,
    letterSpacing: 0,
  );

  /// 가이드 medium/c1 (12/18) — xlg 배지
  static const mediumC1 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 18 / 12,
    letterSpacing: -0.2,
  );

  /// 가이드 regular/h5 16(lh AUTO=20) — 탭 비선택
  static const regularH5 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 20 / 16,
    letterSpacing: -0.3,
  );

  static const regularH11 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 18 / 13,
    letterSpacing: -0.2,
  );

  /// 가이드 bold/c0 (12, 줄 높이 100%) — 스코어 합계
  static const boldC0L12 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.0,
    letterSpacing: -0.2,
  );

  /// 가이드 medium/h7 줄 높이 100% — 표 본문 · 토글(Round) 글자
  static const mediumH7L14 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.0,
    letterSpacing: -0.2,
  );

  /// 가이드 regular/h5 줄 높이 100% — 프로필 파 대비
  static const regularH5L16 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.0,
    letterSpacing: -0.3,
  );

  /// 가이드 bold/s2 — 히어로 대형 타이틀 (42, 줄 높이 130%)
  static const boldS2 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 42,
    fontWeight: FontWeight.w700,
    height: 1.3,
    letterSpacing: 0,
  );

  /// 가이드 bold/s1 — 섹션 대제목 (24, 줄 높이 130%)
  static const boldS1 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.3,
    letterSpacing: 0,
  );

  /// 가이드 light/s3 — 라이트 대형 타이틀 (36, 자동)
  static const lightS3 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 36,
    fontWeight: FontWeight.w300,
    height: 1.25,
    letterSpacing: 0,
  );

  /// 가이드 bold/h1 — 페이지 · 모달 타이틀 (20/30)
  static const boldH1 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 30 / 20,
    letterSpacing: -0.3,
  );

  /// 가이드 bold/h12 (13/18)
  static const boldH12 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    height: 18 / 13,
    letterSpacing: -0.2,
  );

  /// 가이드 bold/c0 (12, 자동)
  static const boldC0 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: -0.2,
  );

  /// 가이드 bold/c2 (10, 자동)
  static const boldC2 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: 0,
  );

  /// 가이드 medium/h9 (16/22)
  static const mediumH9 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 22 / 16,
    letterSpacing: -0.3,
  );

  /// 가이드 medium/h10 (15/20)
  static const mediumH10 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 15,
    fontWeight: FontWeight.w500,
    height: 20 / 15,
    letterSpacing: -0.2,
  );

  /// 가이드 medium/h7 (14, 자동)
  static const mediumH7 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.25,
    letterSpacing: -0.2,
  );

  /// 가이드 regular/h3 (18, 자동)
  static const regularH3 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 1.25,
    letterSpacing: -0.2,
  );

  /// 가이드 regular/b15-wide — 긴 본문 (15/24)
  static const regularB15Wide = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 24 / 15,
    letterSpacing: -0.2,
  );

  /// 가이드 regular/c3 (10, 자동)
  static const regularC3 = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.25,
    letterSpacing: 0,
  );
}
