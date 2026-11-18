import 'package:flutter/material.dart';

import '../../components/container/app_container.dart';
import '../../components/divider/app_divider.dart';
import '../../components/scorecard/app_report_table.dart';
import '../../components/scorecard/app_scorecard.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_scorecard_detail_avatar.dart';
import 'report_analysis_app_bar.dart';
import 'report_scorecard_detail_hole.dart';
import 'report_scorecard_detail_ranking.dart';
import 'report_scorecard_detail_round.dart';
import 'report_scorecard_detail_scorecard.dart';
import 'report_scorecard_detail_shot.dart';
import 'report_scorecard_detail_swing.dart';
import 'report_scorecard_detail_top.dart';

/// 경기 방식 — 스트로크(SCORE · PUTT 줄) · 매치(팀 MATCH 줄)
enum ReportScorecardDetailGameType { stroke, match }

/// 스코어카드 한 묶음(전반 · 후반) — HOLE · PAR · (SCORE · PUTT | MATCH)
class ReportScorecardDetailHalfData {
  const ReportScorecardDetailHalfData({
    required this.holeSide,
    required this.parList,
    required this.parTotalText,
    this.scoreList = const [],
    this.scoreTotalText = '',
    this.puttList = const [],
    this.puttTotalText = '',
    this.matchList = const [],
    this.matchTotal,
  });

  /// out 1~9 · in 10~18
  final AppScorecardHoleSide holeSide;

  /// PAR 9홀 · 합계
  final List<String> parList;
  final String parTotalText;

  /// 스트로크 — 타수 9홀(셀 모양 포함) · 합계
  final List<AppScoreEntry> scoreList;
  final String scoreTotalText;

  /// 스트로크 — 퍼트 9홀 · 합계
  final List<String> puttList;
  final String puttTotalText;

  /// 매치 — 9홀 결과 · 합계 ('7DN')
  final List<AppMatchEntry> matchList;
  final AppMatchEntry? matchTotal;
}

/// 플레이어(팀) 한 장 — report/scorecardProfile + Score
class ReportScorecardDetailPlayerData {
  const ReportScorecardDetailPlayerData({
    required this.nameText,
    required this.scoreText,
    required this.avatar,
    this.scoreDiffText,
    this.isMe = false,
    this.memberCountText,
    this.memberList = const [],
    this.isExpanded = true,
    this.halfList = const [],
  });

  /// '라이언' · 'Team ACE'
  final String nameText;

  /// 타수 '121' · 매치 '9DN'
  final String scoreText;

  /// 파 대비 '(+7)' — 매치는 없음(null)
  final String? scoreDiffText;

  final ReportScorecardDetailAvatarData avatar;

  /// 내 기록 표시 (사진 오른쪽 아래 '나')
  final bool isMe;

  /// 팀 인원 칩 '6명' — 팀이 아니면 null
  final String? memberCountText;

  /// 칩을 누르면 펼치는 팀원 이름
  final List<String> memberList;

  /// 점수 영역 펼침 (시안: 마지막 사람만 접힘)
  final bool isExpanded;

  /// 전반 · 후반 묶음 (9홀은 하나)
  final List<ReportScorecardDetailHalfData> halfList;
}

/// 랭킹보드 한 줄 — rankingListSingle
class ReportScorecardDetailRankingData {
  const ReportScorecardDetailRankingData({
    required this.rankText,
    required this.nameText,
    required this.scoreText,
  });

  /// '99' · '1'
  final String rankText;
  final String nameText;

  /// '112타'
  final String scoreText;
}

/// 스윙영상 한 칸 — thumbnailReport
class ReportScorecardDetailSwingData {
  const ReportScorecardDetailSwingData({
    required this.titleText,
    required this.valueText,
    this.image,
  });

  /// '어프로치'
  final String titleText;

  /// '20.1m'
  final String valueText;

  /// 썸네일 이미지 (에셋 경로 — 실제는 서버 이미지, 없으면 빈 썸네일)
  final String? image;
}

/// 라운드분석 한 줄 — report/roundTableRow
class ReportScorecardDetailRoundData {
  const ReportScorecardDetailRoundData({
    required this.labelText,
    required this.userValueText,
    required this.userUnitText,
    this.avgValueText = '',
    this.avgUnitText = '',
    this.isPending = false,
    this.gradeIcon,
  });

  /// '최대 비거리'
  final String labelText;

  /// 나 '255.2' · 'm'
  final String userValueText;
  final String userUnitText;

  /// 등급평균 '250.9' · 'm'
  final String avgValueText;
  final String avgUnitText;

  /// 등급평균 '집계중' · 평가 없음 (Figma state=Pending)
  final bool isPending;

  /// 평가 등급 아이콘 22 (에셋 경로 — ReportScorecardDetailAssets.gradeS · A · B · C). null 이면 허브 기본 S
  final String? gradeIcon;
}

/// 02.0.CategoryHome_Report_Scorecard_Detail 데이터 (stroke 18H · stroke 9H · team)
class ReportScorecardDetailViewData {
  const ReportScorecardDetailViewData({
    required this.titleText,
    required this.storeText,
    required this.dateText,
    required this.courseText,
    required this.regionText,
    required this.outCourseText,
    required this.inCourseText,
    required this.gameType,
    required this.gameModeText,
    required this.metaList,
    required this.playerList,
    required this.swingTitleText,
    required this.swingList,
    required this.roundTitleText,
    required this.holeTitleText,
    required this.holeOutText,
    required this.holeInText,
    required this.holeNumberText,
    required this.holeParText,
    required this.holeDistanceText,
    required this.holeResultText,
    required this.shotTitleText,
    required this.shotList,
    this.rankingTitleText,
    this.rankingCountText,
    this.swingCountText,
    this.roundCountText,
    this.holeCountText,
    this.shotCountText,
    this.myRanking,
    this.rankingList = const [],
    this.roundList = const [],
    this.roundEmptyText,
    this.holeSide = AppContainerToggleState.right,
    this.holeMapImage,
    this.hasShotPlayer = false,
  });

  /// OUT · IN 만 바꾼 값 (미리보기 반응용)
  ReportScorecardDetailViewData copyWith({AppContainerToggleState? holeSide}) =>
      ReportScorecardDetailViewData(
        titleText: titleText,
        storeText: storeText,
        dateText: dateText,
        courseText: courseText,
        regionText: regionText,
        outCourseText: outCourseText,
        inCourseText: inCourseText,
        gameType: gameType,
        gameModeText: gameModeText,
        metaList: metaList,
        playerList: playerList,
        swingTitleText: swingTitleText,
        swingList: swingList,
        roundTitleText: roundTitleText,
        holeTitleText: holeTitleText,
        holeOutText: holeOutText,
        holeInText: holeInText,
        holeNumberText: holeNumberText,
        holeParText: holeParText,
        holeDistanceText: holeDistanceText,
        holeResultText: holeResultText,
        shotTitleText: shotTitleText,
        shotList: shotList,
        rankingTitleText: rankingTitleText,
        rankingCountText: rankingCountText,
        swingCountText: swingCountText,
        roundCountText: roundCountText,
        holeCountText: holeCountText,
        shotCountText: shotCountText,
        myRanking: myRanking,
        rankingList: rankingList,
        roundList: roundList,
        roundEmptyText: roundEmptyText,
        holeSide: holeSide ?? this.holeSide,
        holeMapImage: holeMapImage,
        hasShotPlayer: hasShotPlayer,
      );

  /// 앱 바 '스코어카드 상세'
  final String titleText;

  /// 매장 '프렌즈 스크린 판교 파미어스몰' · 날짜 '2023.9.17'
  final String storeText;
  final String dateText;

  /// 골프장 '롯데스카이힐부여' · 지역 배지 '전라도' · 코스 '계백장군' | '의자왕'
  final String courseText;
  final String regionText;
  final String outCourseText;
  final String inCourseText;

  /// 경기 방식 — 아이콘 · 점수 줄 · 범례가 바뀜
  final ReportScorecardDetailGameType gameType;

  /// '스트로크' · '포썸스트로크'
  final String gameModeText;

  /// 오른쪽 정보 — 'Q' | '마스터' | '4명' | '18H'
  final List<String> metaList;

  /// 플레이어(팀) 스코어카드
  final List<ReportScorecardDetailPlayerData> playerList;

  /// 랭킹보드 '랭킹보드' · 횟수(시안 11-18 부터 없음 — null) — 팀 경기는 제목도 없음(null)
  final String? rankingTitleText;
  final String? rankingCountText;

  /// 랭킹보드 내 순위 (맨 위) · 전체 순위
  final ReportScorecardDetailRankingData? myRanking;
  final List<ReportScorecardDetailRankingData> rankingList;

  /// 스윙영상 '스윙영상' · 횟수(시안 11-18 부터 없음 — null)
  final String swingTitleText;
  final String? swingCountText;
  final List<ReportScorecardDetailSwingData> swingList;

  /// 라운드분석 '라운드분석' · 횟수(시안 11-18 부터 없음 — null)
  final String roundTitleText;
  final String? roundCountText;
  final List<ReportScorecardDetailRoundData> roundList;

  /// 라운드분석을 못 할 때 안내 (있으면 표 대신)
  /// '18홀 라운드를 완료하지 않은 경우\n라운드 분석을 지원하지 않아요.'
  final String? roundEmptyText;

  /// 홀 공략 기록 '홀 공략 기록' · 횟수(시안 11-18 부터 없음 — null) · 토글 'OUT' | 'IN'
  final String holeTitleText;
  final String? holeCountText;
  final String holeOutText;
  final String holeInText;

  /// 고른 토글 (시안 11-18: OUT = left)
  final AppContainerToggleState holeSide;

  /// 홀 지도 이미지 (없으면 시안 자리 표시 상자)
  final String? holeMapImage;

  /// 홀 넘김 줄 '1H' · 'Par 4' · '310.0m' · '3온 2퍼팅'
  final String holeNumberText;
  final String holeParText;
  final String holeDistanceText;
  final String holeResultText;

  /// 샷 기록 '샷 기록' · 횟수(시안 11-18 부터 없음 — null)
  final String shotTitleText;
  final String? shotCountText;
  final List<AppShotRowData> shotList;

  /// 플레이어 열 (팀) — 표가 가로로 스크롤됨
  final bool hasShotPlayer;
}

/// 스코어카드 상세 — Figma 02.0.CategoryHome_Report_Scorecard_Detail_*
/// (stroke_18H 37869:29855 · team 37869:29993 · stroke_9H 37869:30114)
class ReportScorecardDetailView extends StatelessWidget {
  const ReportScorecardDetailView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onShareTap,
    this.onScorecardExpandedChange,
    this.onTeamMemberTap,
    this.onRankingRefreshTap,
    this.onSwingTap,
    this.onHoleSideChange,
    this.onHolePrevTap,
    this.onHoleNextTap,
  });

  final ReportScorecardDetailViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onShareTap;

  /// (플레이어 순서, 펼침)
  final void Function(int index, bool isExpanded)? onScorecardExpandedChange;

  /// (팀 순서, 팀원 목록 열림)
  final void Function(int index, bool isOpen)? onTeamMemberTap;

  final VoidCallback? onRankingRefreshTap;

  /// 스윙영상 순서
  final ValueChanged<int>? onSwingTap;

  /// 홀 공략 기록 OUT · IN
  final ValueChanged<AppContainerToggleState>? onHoleSideChange;
  final VoidCallback? onHolePrevTap;
  final VoidCallback? onHoleNextTap;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.viewPaddingOf(context);
    return Material(
      color: AppColors.backgroundPrimary,
      child: Column(
        children: [
          SizedBox(height: padding.top),
          ReportAnalysisAppBar(
            titleText: data.titleText,
            onBackTap: onBackTap,
            onShareTap: onShareTap,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ReportScorecardDetailTop(data: data),
                  const AppSpace(),
                  ReportScorecardDetailScorecard(
                    data: data,
                    onExpandedChange: onScorecardExpandedChange,
                    onTeamMemberTap: onTeamMemberTap,
                  ),
                  if (data.rankingTitleText != null)
                    ReportScorecardDetailRanking(
                      data: data,
                      onRefreshTap: onRankingRefreshTap,
                    ),
                  ReportScorecardDetailSwing(
                    data: data,
                    onSwingTap: onSwingTap,
                  ),
                  ReportScorecardDetailRound(data: data),
                  ReportScorecardDetailHole(
                    data: data,
                    onSideChange: onHoleSideChange,
                    onPrevTap: onHolePrevTap,
                    onNextTap: onHoleNextTap,
                  ),
                  ReportScorecardDetailShot(data: data),
                  SizedBox(height: padding.bottom),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
