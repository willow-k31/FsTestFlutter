import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

import 'screen_entry.dart';
import 'screen_list.dart';

/// 프로토타입 경로 — #/screens · #/screens?menu=booking · #/{메뉴}/{화면}?state=…
Route<dynamic> onGenerateRoute(RouteSettings settings) => MaterialPageRoute(
  settings: settings,
  builder: (context) => _buildPage(context, settings.name),
);

/// 경로 → 화면
Widget _buildPage(BuildContext context, String? name) {
  final uri = Uri.parse(name ?? '/screens');
  final path = uri.path.isEmpty || uri.path == '/' ? '/screens' : uri.path;
  if (path == '/screens') {
    return ScreenListPage(initialMenu: uri.queryParameters['menu']);
  }
  final entry = findEntry(path);
  if (entry == null) return const _NotFound();
  final state = uri.queryParameters['state'] ?? entry.states.first;
  return entry.builder(context, state, _Nav(context));
}

class _Nav implements PreviewNav {
  _Nav(this.context);

  final BuildContext context;

  @override
  void go(String route) => Navigator.of(context).pushNamed(route);

  @override
  void replace(String route) => Navigator.of(context).pushReplacement(
    PageRouteBuilder<void>(
      settings: RouteSettings(name: route),
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
      pageBuilder: (ctx, _, _) => _buildPage(ctx, route),
    ),
  );

  @override
  void back() {
    final nav = Navigator.of(context);
    if (nav.canPop()) {
      nav.pop();
    } else {
      nav.pushReplacementNamed('/screens');
    }
  }

  @override
  void backTo(String route) {
    final nav = Navigator.of(context);
    var found = false;
    nav.popUntil((r) {
      final path = Uri.parse(r.settings.name ?? '').path;
      found = path == Uri.parse(route).path;
      return found || r.isFirst;
    });
    if (!found) replace(route);
  }

  @override
  void noDesign([String what = '']) {
    ScaffoldMessenger.maybeOf(context)
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            what.isEmpty ? '시안 없음' : '시안 없음 — $what',
            style: AppTypography.regularH8.copyWith(
              color: AppColors.contentsWhite,
            ),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Future<T?> showOverlay<T>(WidgetBuilder builder) => showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'overlay',
    barrierColor: const Color(0x00000000),
    pageBuilder: (ctx, _, _) => builder(ctx),
  );

  // ── 인터랙션 시작: 바텀시트 열림 (허브 AppBottomSheet.show — 아래에서 올라옴 · 딤 서서히) ──
  // AppBottomSheet.show 와 같은 설정 — 바탕 투명(시트가 radius · 색을 그림) · 딤 transparent/dim ·
  // 높이는 시트가 정함(isScrollControlled). 올라오는 · 내려가는 움직임은 Flutter 바텀시트 기본값
  @override
  Future<T?> showSheet<T>(WidgetBuilder builder) => showModalBottomSheet<T>(
    context: context,
    backgroundColor: Colors.transparent,
    barrierColor: AppColors.transparentDim,
    isScrollControlled: true,
    builder: builder,
  );
  // ── 인터랙션 끝: 바텀시트 열림 ──
}

class _NotFound extends StatelessWidget {
  const _NotFound();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () =>
              Navigator.of(context).pushReplacementNamed('/screens'),
          child: Text(
            '없는 경로 — 화면 뷰 리스트로',
            style: AppTypography.boldH6.copyWith(
              color: AppColors.contentsPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
