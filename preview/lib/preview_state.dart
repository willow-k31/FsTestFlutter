import 'package:flutter/widgets.dart';

/// 미리보기에서 누른 반응(고른 날짜 · 정렬 · 라디오 · 입력 글자)을 들고 있는 칸.
/// 화면 뷰는 그림만 그리고, 바뀐 값은 여기서 들고 있다가 ViewData 로 다시 넘긴다.
class PreviewState<T> extends StatefulWidget {
  const PreviewState({super.key, required this.initial, required this.builder});

  final T initial;
  final Widget Function(BuildContext context, T value, ValueSetter<T> update)
  builder;

  @override
  State<PreviewState<T>> createState() => _PreviewStateState<T>();
}

class _PreviewStateState<T> extends State<PreviewState<T>> {
  late T _value = widget.initial;

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, _value, (v) => setState(() => _value = v));
}
