import 'package:flutter/material.dart';

import '../../components/app_bar/app_app_bar.dart';
import '../../components/button/app_button_combination.dart';
import '../../components/toast/app_toast.dart';
import '../../components/toggle/app_toggle.dart';
import '../../theme/app_tokens.dart';
import 'contents/report_scorecard_share_background_item.dart';
import 'contents/report_scorecard_share_layout_item.dart';
import 'report_scorecard_share_basic_card.dart';
import 'report_scorecard_share_card.dart';
import 'report_scorecard_share_edit_panel.dart';

/// 공유 방식 — 위 toggleTextSquare 의 기본형(왼쪽) · 편집형(오른쪽)
enum ReportScorecardShareMode { basic, edit }

/// 02.0.CategoryHome_Report_Scorecard_share_* 데이터 (기본형 · 편집형 한 화면)
class ReportScorecardShareViewData {
  const ReportScorecardShareViewData({
    required this.titleText,
    required this.basicText,
    required this.editText,
    required this.mode,
    required this.basicCard,
    required this.shareCard,
    required this.editTabList,
    required this.backgroundList,
    required this.layoutList,
    required this.saveText,
    required this.shareText,
    this.editTab = ReportScorecardShareEditTab.background,
    this.selectedBackgroundIndex = 0,
    this.toastText,
    this.toastId,
  });

  /// 앱 바 '스코어카드 공유하기'
  final String titleText;

  /// 토글 '기본형' · '편집형'
  final String basicText;
  final String editText;

  /// 지금 고른 방식
  final ReportScorecardShareMode mode;

  /// 기본형 카드 (스코어카드 표)
  final ReportScorecardShareBasicCardData basicCard;

  /// 편집형 카드 (사진 + 레이아웃) — 고른 레이아웃은 shareCard.layout
  final ReportScorecardShareCardData shareCard;

  /// 편집형 아래 탭 '배경' · '레이아웃' 과 고른 탭
  final List<String> editTabList;
  final ReportScorecardShareEditTab editTab;

  /// 배경 고르기 (캐릭터 · 코스 · 카메라 · 앨범) · 고른 순서
  final List<ReportScorecardShareBackgroundData> backgroundList;
  final int selectedBackgroundIndex;

  /// 레이아웃 고르기 (개인 A~F · 팀 A · C · E · F)
  final List<ReportScorecardShareLayoutOptionData> layoutList;

  /// 하단 버튼 '이미지 저장' · '공유하기'
  final String saveText;
  final String shareText;

  /// 토스트 '이미지 저장이 완료되었습니다.' — null 이면 숨김
  final String? toastText;

  /// 같은 토스트를 다시 띄울 때 바꾸는 값 (개발 추가)
  final Object? toastId;

  ReportScorecardShareViewData copyWith({
    ReportScorecardShareCardData? shareCard,
    int? selectedBackgroundIndex,
    String? toastText,
    Object? toastId,
    bool clearToast = false,
  }) => ReportScorecardShareViewData(
    titleText: titleText,
    basicText: basicText,
    editText: editText,
    mode: mode,
    basicCard: basicCard,
    shareCard: shareCard ?? this.shareCard,
    editTabList: editTabList,
    editTab: editTab,
    backgroundList: backgroundList,
    selectedBackgroundIndex:
        selectedBackgroundIndex ?? this.selectedBackgroundIndex,
    layoutList: layoutList,
    saveText: saveText,
    shareText: shareText,
    toastText: clearToast ? null : (toastText ?? this.toastText),
    toastId: toastId ?? this.toastId,
  );
}

/// 스코어카드 공유하기 — Figma 02.0.CategoryHome_Report_Scorecard_share_default (37869:28592) ·
/// _team · _incomplete · _edit_background · _edit_layout · _edit_layout_team.
/// 기본형 · 편집형은 같은 화면의 토글이라 한 화면 뷰로 그린다
class ReportScorecardShareView extends StatelessWidget {
  const ReportScorecardShareView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onModeTap,
    this.onEditTabTap,
    this.onBackgroundTap,
    this.onLayoutTap,
    this.onSaveTap,
    this.onShareTap,
    this.onToastClose,
  });

  final ReportScorecardShareViewData data;
  final VoidCallback? onBackTap;

  /// 토글 — 기본형 · 편집형
  final ValueChanged<ReportScorecardShareMode>? onModeTap;

  /// 편집형 아래 탭 순서 (0 배경 · 1 레이아웃)
  final ValueChanged<int>? onEditTabTap;

  /// 배경 고르기 순서
  final ValueChanged<int>? onBackgroundTap;

  /// 레이아웃 고르기 순서 (layoutList 안)
  final ValueChanged<int>? onLayoutTap;

  /// 이미지 저장 · 공유하기
  final VoidCallback? onSaveTap;
  final VoidCallback? onShareTap;

  /// 토스트가 시간이 지나 닫힐 때 (개발 추가)
  final VoidCallback? onToastClose;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.viewPaddingOf(context);
    final isEdit = data.mode == ReportScorecardShareMode.edit;
    return Material(
      color: AppColors.backgroundPrimary,
      child: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: padding.top),
              AppAppBar(
                state: AppAppBarState.center,
                titleText: data.titleText,
                hasIconRight1st: false,
                hasIconRight2nd: false,
                onIconLeft: onBackTap,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.paddingGlobal,
                          AppSpacing.paddingContainerSm,
                          AppSpacing.paddingGlobal,
                          0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: AppSpacing.gapContainerSm,
                          children: [
                            AppToggleContents(
                              state: isEdit
                                  ? AppToggleSide.right
                                  : AppToggleSide.left,
                              textL: data.basicText,
                              textR: data.editText,
                              fill: true,
                              onChange: onModeTap == null
                                  ? null
                                  : (side) => onModeTap!(
                                      side == AppToggleSide.left
                                          ? ReportScorecardShareMode.basic
                                          : ReportScorecardShareMode.edit,
                                    ),
                            ),
                            if (isEdit)
                              ReportScorecardShareCardFrame(
                                data: data.shareCard,
                              )
                            else
                              ReportScorecardShareBasicCard(
                                data: data.basicCard,
                              ),
                          ],
                        ),
                      ),
                      if (isEdit) ...[
                        const SizedBox(height: AppSpacing.paddingContainerSm),
                        ReportScorecardShareEditPanel(
                          tabList: data.editTabList,
                          editTab: data.editTab,
                          backgroundList: data.backgroundList,
                          selectedBackgroundIndex: data.selectedBackgroundIndex,
                          layoutList: data.layoutList,
                          selectedLayout: data.shareCard.layout,
                          onEditTabTap: onEditTabTap,
                          onBackgroundTap: onBackgroundTap,
                          onLayoutTap: onLayoutTap,
                        ),
                      ] else
                        const SizedBox(height: AppSpacing.paddingScreenBottom),
                    ],
                  ),
                ),
              ),
              // 버튼 조합 54 + 12 + 기기 하단 inset (Safe Area)
              ColoredBox(
                color: AppColors.surfacePrimary,
                child: Column(
                  children: [
                    AppButtonCombination(
                      hasMiddle: false,
                      cancelText: data.saveText,
                      confirmText: data.shareText,
                      onCancel: onSaveTap,
                      onConfirm: onShareTap,
                    ),
                    SizedBox(height: padding.bottom),
                  ],
                ),
              ),
            ],
          ),
          // 토스트 — 화면 아래 40 + inset · 좌우 12 (허브 AppToastHost)
          AppToastHost(
            isOpen: data.toastText != null,
            textNotice: data.toastText,
            toastId: data.toastId,
            onClose: onToastClose,
          ),
        ],
      ),
    );
  }
}
