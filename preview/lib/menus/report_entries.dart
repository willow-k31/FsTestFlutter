import '../screen_entry.dart';
import 'report_analysis_entries.dart';
import 'report_club_detail_entries.dart';
import 'report_club_record_entries.dart';
import 'report_club_stats_entries.dart';
import 'report_home_entries.dart';
import 'report_scorecard_detail_entries.dart';
import 'report_scorecard_entries.dart';
import 'report_scorecard_share_entries.dart';
import 'report_shot_data_entries.dart';
import 'report_training_entries.dart';

/// 리포트 메뉴 — Figma 「🟢 리포트」 27921:49273 (프레임 56개 전부)
const reportEntries = <ScreenEntry>[
  ...reportHomeEntries,
  ...reportTrainingEntries,
  ...reportAnalysisEntries,
  ...reportClubRecordEntries,
  ...reportClubStatsEntries,
  ...reportClubDetailEntries,
  ...reportShotDataEntries,
  ...reportScorecardEntries,
  ...reportScorecardDetailEntries,
  ...reportScorecardShareEntries,
];
