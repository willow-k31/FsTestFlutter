import 'package:flutter/widgets.dart';

/// 미리보기 앱이 화면 뷰를 열 때 넘겨 주는 이동 도구.
/// 화면 뷰 안에는 이동 코드를 넣지 않고, 메뉴 entries 파일에서 콜백에 연결한다.
abstract class PreviewNav {
  /// '#/{메뉴}/{화면}?state=…' 의 # 뒤 경로로 이동 (예: '/booking/booking_list')
  void go(String route);

  /// 지금 화면을 다른 화면 · 정지 상태 링크로 바꿈 — 뒤로 가기 기록에 쌓지 않음
  /// (화면 뷰가 다른 탭 이동 · `?state=sheet…` 정지 화면 닫기)
  ///
  /// 같은 화면 안의 변화(토글 · 탭 · 카드 고르기 · 칩)에는 쓰지 않는다 — 화면을 통째로 새로 그려
  /// 컴포넌트 모션(스프링 등)이 사라지고 스크롤도 맨 위로 돌아간다. 그런 변화는 PreviewState 의
  /// update 로 값만 바꾼다(실제 앱 Cubit 의 emit(state.copyWith(…)) 과 같은 방식)
  void replace(String route);

  /// 이전 화면으로
  void back();

  /// 기록에 [route] 화면이 있으면 그 화면까지 닫고, 없으면 그 화면으로 바꿈
  /// (예약 취소 닫기 → 목록)
  void backTo(String route);

  /// 시안이 없는 화면으로 가는 버튼 — "시안 없음" 안내
  void noDesign([String what = '']);

  /// 미리보기 안에서 띄우는 시트 · 팝업
  Future<T?> showOverlay<T>(WidgetBuilder builder);

  /// 바텀시트를 앱과 같은 방식으로 띄움 — 허브 AppBottomSheet.show 와 같은 showModalBottomSheet
  /// (아래에서 올라옴 · 딤 서서히 · 아래로 끌어 닫기). [builder] 는 시트만 그린다(딤 없이)
  Future<T?> showSheet<T>(WidgetBuilder builder);
}

/// 화면 뷰 리스트 한 줄 (02 flutter-publish 1장 · 03 folder-rules 7장)
class ScreenEntry {
  const ScreenEntry({
    required this.no,
    required this.name,
    required this.menu,
    required this.screen,
    required this.view,
    required this.figmaNodeIds,
    required this.states,
    required this.builder,
    this.golden,
    this.note,
  });

  /// 번호 (Figma 프레임 이름 앞 번호 · 메뉴 안 순서)
  final String no;

  /// 화면명 (Figma 프레임 이름)
  final String name;

  /// 메뉴 폴더 (booking · training_ticket · point_cash)
  final String menu;

  /// 화면 경로 이름 (snake_case) — #/{menu}/{screen}
  final String screen;

  /// 화면 뷰 클래스 이름
  final String view;

  /// 상태 이름 → Figma 노드 id
  final Map<String, String> figmaNodeIds;

  /// 상태 이름 목록 (첫 번째가 기본)
  final List<String> states;

  /// 상태 이름을 받아 화면을 그린다
  final Widget Function(BuildContext context, String state, PreviewNav nav)
  builder;

  /// 골든 테스트 파일 경로
  final String? golden;

  /// 비고 (시안 없음 · 토큰 대기 …)
  final String? note;

  String get route => '/$menu/$screen';
}

/// 메뉴 묶음
class ScreenMenu {
  const ScreenMenu({
    required this.key,
    required this.title,
    required this.figmaSectionId,
    required this.entries,
  });

  final String key;
  final String title;
  final String figmaSectionId;
  final List<ScreenEntry> entries;
}
