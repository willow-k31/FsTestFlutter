import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

/// 화면 위 시트 자리 — 딤(transparent/dim) + 아래 붙인 시트. 딤을 누르면 [onDimTap]
/// (AppBottomSheet.show 와 같은 모습을 미리보기 · 골든에서 겹쳐 그릴 때 씀)
class ReportHomeSheetOverlay extends StatelessWidget {
  const ReportHomeSheetOverlay({super.key, required this.sheet, this.onDimTap});

  final Widget sheet;
  final VoidCallback? onDimTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: onDimTap,
            child: const ColoredBox(color: AppColors.transparentDim),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          // 시트 글자 기본 스타일 · 리플 자리 (showModalBottomSheet 의 Material 과 같음)
          child: Material(type: MaterialType.transparency, child: sheet),
        ),
      ],
    );
  }
}
