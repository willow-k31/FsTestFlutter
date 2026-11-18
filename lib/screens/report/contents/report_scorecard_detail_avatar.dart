import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../theme/app_tokens.dart';
import '../report_scorecard_detail_assets.dart';

/// 프로필 사진 자리 — 사진 · 팀 로고 · 기본 그림 중 하나
class ReportScorecardDetailAvatarData {
  const ReportScorecardDetailAvatarData({this.image, this.teamLogo});

  /// 사진 (에셋 경로 — 실제는 서버 이미지)
  final String? image;

  /// 팀 로고 SVG — 검은 원 가운데에 그림 (Figma img/Profile ACE · EPIC · BEST)
  final String? teamLogo;
}

/// img/Profile 36 원 안에 들어가는 그림 — AppScorecard avatar 슬롯에 넣음
/// (원 자르기 · 크기 36 은 허브 AppScorecardProfile 이 함)
class ReportScorecardDetailAvatar extends StatelessWidget {
  const ReportScorecardDetailAvatar({super.key, required this.data});

  final ReportScorecardDetailAvatarData data;

  @override
  Widget build(BuildContext context) => SizedBox.expand(child: _picture());

  Widget _picture() {
    final logo = data.teamLogo;
    if (logo != null) {
      // 팀 로고 — gray/900 바탕 + 로고 원래 크기 가운데
      return ColoredBox(
        color: AppColors.surfaceInverse,
        child: Center(child: SvgPicture.asset(logo)),
      );
    }
    final image = data.image;
    if (image == null) {
      return SvgPicture.asset(
        ReportScorecardDetailAssets.profileDefault,
        fit: BoxFit.cover,
      );
    }
    return Image.asset(image, fit: BoxFit.cover);
  }
}
