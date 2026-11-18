import 'package:flutter/material.dart';

/// 스코어카드 공유 — 토큰이 없는 시안 값 모음 (모두 토큰 대기 · 전달 표에 적음)
/// 숫자 · 색을 화면 곳곳에 두지 않고 여기 한 곳에만 둔다
class ReportScorecardShareStyle {
  ReportScorecardShareStyle._();

  // ── 크기 ──

  /// 공유 이미지 카드 한 변 — 토큰 대기: 템플릿 360×360 (화면에서는 폭에 맞춰 줄임)
  static const cardSize = 360.0;

  /// 레이아웃 썸네일 한 변 — 토큰 대기: 90
  static const layoutThumbSize = 90.0;

  /// 18홀 띠(B · D) 홀 칸 폭 — 토큰 대기: 14 (합계 칸은 icon/xs 20)
  static const stripHoleWidth = 14.0;

  /// 기본형 카드 점수 줄 높이 — 토큰 대기: 36 (허브 AppScoreRow 와 같은 값)
  static const scoreRowHeight = 36.0;

  /// 기본형 카드 점수 줄 제목 칸 — 토큰 대기: 최대 44 (허브 AppScoreRow 33 과 다름)
  static const scoreTitleWidth = 44.0;

  /// 기본형 카드 아래 띠 높이 — 토큰 대기: 48
  static const basicFooterHeight = 48.0;

  /// 기본형 카드 아래 로고 칸 — 토큰 대기: 132×16 (로고 122×12 + 안쪽 여백)
  static const basicLogoBoxWidth = 132.0;

  /// 카메라 아이콘 — 토큰 대기: 32 (icon 토큰에 32 없음)
  static const cameraIconSize = 32.0;

  /// 캐릭터 아이콘 — 토큰 대기: 21.6×18.9 (레이어 _1 원래 크기)
  static const characterIconSize = Size(21.6, 18.9);

  // ── 색 ──

  /// 기본형 카드 아래 띠 — 토큰 대기: gray/700 #3E454B (Semantic 없음)
  static const basicFooterColor = Color(0xFF3E454B);

  /// 고른 배경 · 레이아웃 위 흰 막 — 토큰 대기: white 60%
  static const selectedOverlay = Color(0x99FFFFFF);

  /// 레이아웃 C 합계 칩 — 토큰 대기: gray/50 #F6F8F9 20%
  static const sideTotalChip = Color(0x33F6F8F9);

  /// 기본형 카드 그림자 — 토큰 대기: 0 0 20 10 #162B4F 2% (shadow/* 에 없음)
  static const basicCardShadow = [
    BoxShadow(color: Color(0x05162B4F), blurRadius: 20, spreadRadius: 10),
  ];

  // ── 사진 위 딤 (레이아웃별) ──

  /// A — 토큰 대기: #0D1322 0% (23.6%) → 14% (51.9%) → 50% (100%)
  static const dimA = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x000D1322), Color(0x240D1322), Color(0x800D1322)],
    stops: [0.23558, 0.51923, 1],
  );

  /// B — 토큰 대기: #0D1322 0% (30.3%) → black 90%
  static const dimB = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x000D1322), Color(0xE6000000)],
    stops: [0.30288, 1],
  );

  /// C — 토큰 대기: #0D1322 0% (30.3%) → black 70%
  static const dimC = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x000D1322), Color(0xB3000000)],
    stops: [0.302885, 1],
  );

  /// D · F — 토큰 대기: 곱하기(multiply) #D9D9D9 0% (y 153) → #737373
  static const dimMultiply = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x00D9D9D9), Color(0xFF737373)],
    stops: [0.425, 1],
  );
}
