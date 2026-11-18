import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

/// FS 진행 막대 — Figma Progress 페이지 (2251:3840).
///
/// - progressBar (2251:3868) — 높이 6 · radius/lg 12. state Default | Disabled
/// - progressContainer (2251:3848) — 막대 → 12 → [사용량 · / 전체 · 남은 양]
///
/// 폭은 부모를 채운다(시안 288 — 카드 · 팝업 안쪽 폭).
/// 바탕 · 채움 색은 시안이 원시 색(primary-green/400 · gray/300 · gray/900)을 바로 쓴다 → AppRawColors.

enum AppProgressState { default_, disabled }

/// progressBar — 바탕 Default primary-green/400 · Disabled gray/300, 채움 gray/900 끝이 둥근 막대
class AppProgressBar extends StatelessWidget {
  const AppProgressBar({
    super.key,
    this.state = AppProgressState.default_,
    this.value = 1 / 3,
    this.semanticsLabel = '진행률',
  });

  final AppProgressState state;

  /// 채운 비율 0 ~ 1 (개발 추가 — 시안은 288 중 96, 1/3)
  final double value;

  /// 화면 낭독용 이름 (개발 추가)
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final v = value.clamp(0.0, 1.0);
    return Semantics(
      label: semanticsLabel,
      value: '${(v * 100).round()}%',
      enabled: state != AppProgressState.disabled,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          height: 6,
          color: state == AppProgressState.disabled
              ? AppRawColors.gray300
              : AppRawColors.primaryGreen400,
          alignment: Alignment.centerLeft,
          child: AnimatedFractionallySizedBox(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            widthFactor: v,
            heightFactor: 1,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                color: AppRawColors.gray900,
                borderRadius: BorderRadius.all(Radius.circular(AppRadius.lg)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// progressContainer — 막대 → gap/contents/2xl 12 → 글자 줄(간격 gap/contents/xs 2).
/// current bold/h6 contents/primary · "/ total" medium/h7 contents/tertiary ·
/// remaining 오른쪽 bold/h6 — Default contents/brand · Disabled contents/secondary
class AppProgressContainer extends StatelessWidget {
  const AppProgressContainer({
    super.key,
    this.state = AppProgressState.default_,
    this.value = 1 / 3,
    this.current = '41분 사용',
    this.hasTotal = true,
    this.total = '120분(하루)',
    this.remaining = '79분 남음',
  });

  final AppProgressState state;
  final double value;
  final String current;
  final bool hasTotal;
  final String total;
  final String remaining;

  static final _totalStyle = AppTypography.mediumH7L20.copyWith(
    height: 1.25,
    color: AppColors.contentsTertiary,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        AppProgressBar(
          state: state,
          value: value,
          semanticsLabel: '$current${hasTotal ? ' / $total' : ''}, $remaining',
        ),
        const SizedBox(height: AppSpacing.gapContents2xl),
        Row(
          children: [
            Text(
              current,
              style: AppTypography.boldH6.copyWith(
                color: AppColors.contentsPrimary,
              ),
            ),
            if (hasTotal) ...[
              const SizedBox(width: AppSpacing.gapContentsXs),
              Text('/', style: _totalStyle),
              const SizedBox(width: AppSpacing.gapContentsXs),
              Text(total, style: _totalStyle),
            ],
            const SizedBox(width: AppSpacing.gapContentsXs),
            Expanded(
              child: Text(
                remaining,
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.boldH6.copyWith(
                  color: state == AppProgressState.disabled
                      ? AppColors.contentsSecondary
                      : AppColors.contentsBrand,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
