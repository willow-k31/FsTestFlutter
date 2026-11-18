import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import 'report_scorecard_share_card_layouts.dart';
import 'report_scorecard_share_style.dart';

/// 공유 이미지 카드 레이아웃 — Figma 템플릿 Default (37869:30235) · Team (37869:30527) 의 A~F
/// (팀 시안은 A · C · E · F 만 있음)
enum ReportScorecardShareLayout { a, b, c, d, e, f }

/// 공유 이미지 카드 데이터 — 보이는 글자는 모두 표기된 그대로 받는다
class ReportScorecardShareCardData {
  const ReportScorecardShareCardData({
    required this.layout,
    required this.background,
    required this.nameText,
    required this.courseText,
    required this.dateText,
    required this.scoreText,
    this.outList = const [],
    this.outTotalText = '',
    this.inList = const [],
    this.inTotalText = '',
  });

  final ReportScorecardShareLayout layout;

  /// 배경 사진 — 사용자 · 시스템 이미지 (캐릭터 · 코스 · 카메라 · 앨범)
  final ImageProvider background;

  /// 플레이어 · 팀 이름 '3초홍길동' · 'Team EPIC'
  final String nameText;

  /// 코스 '비에이비스타-몬티/벨라'
  final String courseText;

  /// 날짜 '2024.07.19'
  final String dateText;

  /// 큰 점수 '74' · '3UP' · '132 (+60)'
  final String scoreText;

  /// 전반 9홀 값 · 합계 — B · D 띠, C 왼쪽 열, F 윗줄 ('1' · '-1' · 'DN')
  final List<String> outList;
  final String outTotalText;

  /// 후반 9홀 값 · 합계 — B · D 띠, C 오른쪽 열, F 아랫줄
  final List<String> inList;
  final String inTotalText;

  /// 레이아웃 · 배경만 바꾼 값 (편집 미리보기용)
  ReportScorecardShareCardData copyWith({
    ReportScorecardShareLayout? layout,
    ImageProvider? background,
  }) => ReportScorecardShareCardData(
    layout: layout ?? this.layout,
    background: background ?? this.background,
    nameText: nameText,
    courseText: courseText,
    dateText: dateText,
    scoreText: scoreText,
    outList: outList,
    outTotalText: outTotalText,
    inList: inList,
    inTotalText: inTotalText,
  );
}

/// 공유 이미지 카드 360×360 — 사진 → 레이아웃 딤 → 글자 · 점수 (Figma 템플릿 A~F).
/// 화면에서는 [ReportScorecardShareCardFrame] 으로 폭에 맞춰 줄여 쓴다
class ReportScorecardShareCard extends StatelessWidget {
  const ReportScorecardShareCard({super.key, required this.data});

  final ReportScorecardShareCardData data;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: ReportScorecardShareStyle.cardSize,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image(image: data.background, fit: BoxFit.cover),
          ReportScorecardShareCardBody(data: data),
        ],
      ),
    );
  }
}

/// 화면 안 카드 — 폭에 맞춰 정사각으로 줄이고 모서리 radius/xl 16 (Figma 편집형 339×339)
class ReportScorecardShareCardFrame extends StatelessWidget {
  const ReportScorecardShareCardFrame({super.key, required this.data});

  final ReportScorecardShareCardData data;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: FittedBox(child: ReportScorecardShareCard(data: data)),
      ),
    );
  }
}
