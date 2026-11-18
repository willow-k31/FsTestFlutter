import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_tokens.dart';

/// FS 썸네일 — Figma Video 페이지 › Video List.
///
/// - thumbnailCommunity (2203:13947) — 158 · radius/xl. 위에 샷 · 거리, 아래 프로필 24 + 닉네임
/// - thumbnailSwing (2203:13957) — 102 · radius/md. 아래 거리 · 샷
/// - thumbnailReport (2203:13964) — 126 · radius/lg. 위에 샷 · 거리
///
/// 그림 위 검정 30% + 흰 글자. 그림이 없으면 빈 썸네일 기호.
/// 에셋: assets/app/video/thumbPlaceholder.svg

const _dir = 'assets/app/video';

TextStyle _tt(double size, FontWeight w, double lh, double ls, Color c) =>
    TextStyle(
      leadingDistribution: TextLeadingDistribution.even,
      fontFamily: AppTypography.family,
      fontSize: size,
      fontWeight: w,
      height: lh,
      letterSpacing: ls,
      color: c,
    );
TextStyle _tH2b(Color c) => _tt(18, FontWeight.w700, 26 / 18, -0.2, c);
TextStyle _tH4b(Color c) => _tt(16, FontWeight.w700, 24 / 16, -0.3, c);
TextStyle _tH6b(Color c) => _tt(14, FontWeight.w700, 20 / 14, -0.2, c);
TextStyle _tH7m(Color c) => _tt(14, FontWeight.w500, 1.25, -0.2, c);
TextStyle _tH8r(Color c) => _tt(14, FontWeight.w400, 20 / 14, -0.2, c);
TextStyle _tC1m(Color c) => _tt(12, FontWeight.w500, 18 / 12, -0.2, c);
Widget _tGapW(double w) => SizedBox(width: w);
Widget _tGapH(double h) => SizedBox(height: h);

/// Figma Video List — thumbnailCommunity 158(radius/xl) | thumbnailSwing 102(radius/md) | thumbnailReport 126(radius/lg)
enum AppThumbnailType { community, swing, report }

/// Thumbnail — Community: 158 위에 [샷 bold/h4 · 거리 bold/h2] → 10 → 프로필 24 + 닉네임.
/// Swing: 102 → 12 → [거리 bold/h4 · 샷 regular/h8]. Report: 126 위에 [샷 medium/h7 · 거리 bold/h6]
class AppThumbnail extends StatelessWidget {
  const AppThumbnail({
    super.key,
    this.type = AppThumbnailType.community,
    this.title = '어프로치',
    this.value = '20.1m',
    this.image,
    this.nickname = 'golfwithaimee',
    this.profile,
    this.onTap,
  });

  final AppThumbnailType type;
  final String title;
  final String value;

  /// 썸네일 (개발 추가 — 비우면 빈 썸네일)
  final ImageProvider? image;
  final String nickname;
  final ImageProvider? profile;
  final VoidCallback? onTap;

  Widget _thumb(double size, double radius, double icon, {Widget? overlay}) =>
      ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          width: size,
          height: size,
          color: AppColors.surfaceSecondary,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (image != null)
                Image(image: image!, fit: BoxFit.cover)
              else
                Center(
                  child: SvgPicture.asset(
                    '$_dir/thumbPlaceholder.svg',
                    width: icon,
                    height: icon,
                  ),
                ),
              if (overlay != null) overlay,
            ],
          ),
        ),
      );

  /// 어둡게 — transparent/thumbnail-dim(gray/900 20%) + 흰 글자 그림자
  Widget _dim(double pad, Widget top, Widget bottom) => Container(
    color: AppColors.transparentThumbnailDim,
    padding: EdgeInsets.all(pad),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [top, bottom],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final white = AppColors.contentsWhite;
    final Widget body = switch (type) {
      AppThumbnailType.report => _thumb(
        126,
        AppRadius.lg,
        72,
        overlay: _dim(
          AppSpacing.paddingContentsLg,
          Text(
            title,
            style: _tH7m(white).copyWith(shadows: AppShadow.textImage),
          ),
          Text(
            value,
            style: _tH6b(white).copyWith(shadows: AppShadow.textImage),
          ),
        ),
      ),
      AppThumbnailType.swing => SizedBox(
        width: 102,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _thumb(102, AppRadius.md, 64),
            _tGapH(AppSpacing.gapContents2xl),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.paddingContents2xs,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value, style: _tH4b(AppColors.contentsPrimary)),
                  _tGapH(AppSpacing.gapContentsSm),
                  Text(title, style: _tH8r(AppColors.contentsPrimary)),
                ],
              ),
            ),
          ],
        ),
      ),
      AppThumbnailType.community => SizedBox(
        width: 158,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _thumb(
              158,
              AppRadius.xl,
              100,
              overlay: _dim(
                AppSpacing.paddingGlobal,
                Text(
                  title,
                  style: _tH4b(white).copyWith(shadows: AppShadow.textImage),
                ),
                Text(
                  value,
                  style: _tH2b(white).copyWith(shadows: AppShadow.textImage),
                ),
              ),
            ),
            _tGapH(AppSpacing.gapContentsXl),
            Row(
              children: [
                ClipOval(
                  child: Image(
                    image:
                        profile ??
                        const AssetImage('assets/app/input/profileSample.png'),
                    width: 24,
                    height: 24,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
                _tGapW(AppSpacing.gapContentsSm),
                Expanded(
                  child: Text(
                    nickname,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _tC1m(AppColors.contentsSecondary),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    };
    return Semantics(
      button: onTap != null,
      label:
          '$title $value 영상${type == AppThumbnailType.community ? ', $nickname' : ''}',
      excludeSemantics: true,
      child: GestureDetector(onTap: onTap, child: body),
    );
  }
}
