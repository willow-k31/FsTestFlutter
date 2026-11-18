import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 화면 맨 아래 — Figma Footer 페이지 (2251:7028).
///
/// - footer (35:6427) — 360 × 160 · kakaoVX 로고 72 가운데
/// - note (2251:7050) — 한 줄 안내 · 좌우 18 · 위아래 20 · 가운데 정렬
/// - noticeContainer (2251:7052) — 유의사항 · 좌우 18 · 위아래 30 · 제목 → 18 → 내용(간격 12)
///
/// 바탕은 모두 surface/secondary, 글자는 contents/secondary. 폭은 화면 폭을 채운다.
/// 에셋: assets/app/footer/kakaovxLogo.svg

/// footer — 높이 160 · surface/secondary, kakaoVX 로고 72 × 14.4 가운데(contents/tertiary)
class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 160,
      color: AppColors.surfaceSecondary,
      alignment: Alignment.center,
      child: Semantics(
        label: 'kakaoVX',
        image: true,
        child: SvgPicture.asset(
          'assets/app/footer/kakaovxLogo.svg',
          width: 72,
          height: 14.4,
          colorFilter: const ColorFilter.mode(
            AppColors.contentsTertiary,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}

/// note — surface/secondary · 좌우 18 · 위아래 20, 글자 medium/c1 12/18 contents/secondary 가운데
class AppNote extends StatelessWidget {
  const AppNote({super.key, this.text = '설정한 값은 다음 로그인 시 반영됩니다.'});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.surfaceSecondary,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.paddingGlobal,
        vertical: AppSpacing.paddingContainerSm,
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppTypography.mediumC1.copyWith(
          color: AppColors.contentsSecondary,
        ),
      ),
    );
  }
}

/// 유의사항 묶음 — 소제목(비우면 없음) + 점 줄들 (개발 추가 — Figma 는 slot)
class AppNoticeGroup {
  const AppNoticeGroup({this.subtitle, required this.items});

  final String? subtitle;
  final List<String> items;
}

const _sampleGroups = [
  AppNoticeGroup(
    subtitle: '신용카드/체크카드',
    items: [
      '카드의 경우 결제 일자에 취소 시, 카드사 매입 전 취소로 간주하여 당일 바로 진행되며, 결제 일자 이후 - 1년동안은 환불 가능합니다. 매입 후 취소의 경우, 영업일 기준 3일 정도 소요됩니다.',
      '이용권 사용내역이 있을경우, 앱을 이용한 환불이 불가합니다. 환불을 원할 시, 매장을 방문해 주세요.',
    ],
  ),
];

/// 점 줄 — 점 칸 3 × 18(원 3 · contents/secondary) → 간격 10 → medium/c1 12/18
class AppNoticeRow extends StatelessWidget {
  const AppNoticeRow({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 3,
          height: 18,
          child: Center(
            child: Container(
              width: 3,
              height: 3,
              decoration: const BoxDecoration(
                color: AppColors.contentsSecondary,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.gapContentsXl),
        Expanded(
          child: Text(
            text,
            style: AppTypography.mediumC1.copyWith(
              color: AppColors.contentsSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

/// noticeContainer — surface/secondary · 좌우 18 · 위아래 30 · 간격 18.
/// 제목 bold/h6 14/20 → 내용(간격 12): 소제목 medium/h7 14 · 점 줄.
/// 내용을 직접 넣으려면 [child] (Figma slot) — [groups] 대신 쓴다
class AppNoticeContainer extends StatelessWidget {
  const AppNoticeContainer({
    super.key,
    this.noteTitle = '유의사항',
    this.groups = _sampleGroups,
    this.child,
  });

  final String noteTitle;
  final List<AppNoticeGroup> groups;
  final Widget? child;

  static List<Widget> _gap12(List<Widget> xs) => [
    for (var i = 0; i < xs.length; i++) ...[
      if (i > 0) const SizedBox(height: AppSpacing.gapContents2xl),
      xs[i],
    ],
  ];

  @override
  Widget build(BuildContext context) {
    final subtitleStyle = AppTypography.mediumH7L20.copyWith(
      height: 1.25,
      color: AppColors.contentsSecondary,
    );
    return Semantics(
      container: true,
      label: noteTitle,
      child: Container(
        width: double.infinity,
        color: AppColors.surfaceSecondary,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingGlobal,
          vertical: AppSpacing.paddingContainerMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              header: true,
              child: Text(
                noteTitle,
                style: AppTypography.boldH6.copyWith(
                  color: AppColors.contentsSecondary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.paddingGlobal),
            child ??
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _gap12([
                    for (final g in groups)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: _gap12([
                          if (g.subtitle != null && g.subtitle!.isNotEmpty)
                            Text(g.subtitle!, style: subtitleStyle),
                          for (final t in g.items) AppNoticeRow(text: t),
                        ]),
                      ),
                  ]),
                ),
          ],
        ),
      ),
    );
  }
}
