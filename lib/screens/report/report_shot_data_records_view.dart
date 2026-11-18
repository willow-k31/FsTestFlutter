import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import '../../view_state.dart';
import 'report_club_record_header.dart';
import 'report_shot_data_table.dart';

/// 표 항목 한 줄 (Figma 'Distance Row' — 이름 bold/h6 + 단위 regular/c3)
class ReportShotDataRowData {
  const ReportShotDataRowData({required this.nameText, required this.unitText});

  /// '비거리'
  final String nameText;

  /// '(m)'
  final String unitText;
}

/// 구질 한 열 (Figma Data Column)
class ReportShotDataColumnData {
  const ReportShotDataColumnData({
    required this.titleText,
    required this.valueList,
  });

  /// '스트레이트'
  final String titleText;

  /// 항목 순서대로 '194.4' · '60.7' … (표기된 글자)
  final List<String> valueList;
}

/// 샷 데이터 · 내기록 화면 값 — Figma 02.0.CategoryHome_Report_ShotData_records
class ReportShotDataRecordsViewData {
  const ReportShotDataRecordsViewData({
    this.viewState = ViewState.loaded,
    required this.titleText,
    required this.tabList,
    this.selectedTabIndex = 0,
    required this.categoryTitleText,
    required this.rowList,
    required this.columnList,
  });

  /// loaded 만 시안 있음 (빈 상태 · 로딩 · 에러 시안 없음)
  final ViewState viewState;

  /// 앱 바 '드라이버 샷 데이터'
  final String titleText;

  /// 위 탭 — ['내기록', '평균기록 비교']
  final List<String> tabList;
  final int selectedTabIndex;

  /// 항목 열 맨 위 '구질'
  final String categoryTitleText;

  /// 항목 (비거리 · 캐리 · 볼스피드 …)
  final List<ReportShotDataRowData> rowList;

  /// 구질 열 (가로 스크롤)
  final List<ReportShotDataColumnData> columnList;
}

/// 샷 데이터 · 내기록 — 머리(앱 바 · 탭) · 구질별 기록 표
class ReportShotDataRecordsView extends StatelessWidget {
  const ReportShotDataRecordsView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onTabTap,
  });

  final ReportShotDataRecordsViewData data;

  /// 앱 바 뒤로
  final VoidCallback? onBackTap;

  /// 위 탭 (내기록 · 평균기록 비교)
  final ValueChanged<int>? onTabTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.backgroundPrimary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ReportClubRecordHeader(
            titleText: data.titleText,
            tabList: data.tabList,
            selectedTabIndex: data.selectedTabIndex,
            onBackTap: onBackTap,
            onTabTap: onTabTap,
          ),
          Expanded(
            child: ReportShotDataTable(
              categoryTitleText: data.categoryTitleText,
              rowList: data.rowList,
              columnList: data.columnList,
            ),
          ),
        ],
      ),
    );
  }
}
