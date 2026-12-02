import 'package:flutter/widgets.dart';

/// An [IndexedStack] that builds each child lazily on first visit and keeps
/// previously visited children mounted so switching tabs never reloads state.
class LazyIndexedStack extends StatefulWidget {
  const LazyIndexedStack({
    required this.index,
    required this.itemCount,
    required this.itemBuilder,
    this.alignment = AlignmentDirectional.topStart,
    this.textDirection,
    this.clipBehavior = Clip.hardEdge,
    this.sizing = StackFit.loose,
    this.collapseOffstageHeight = false,
    super.key,
  });

  final int index;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final AlignmentGeometry alignment;
  final TextDirection? textDirection;
  final Clip clipBehavior;
  final StackFit sizing;

  /// When true, uses [Offstage] so inactive tabs do not inflate scroll height
  /// when placed inside a scrollable parent while still preserving their state.
  final bool collapseOffstageHeight;

  @override
  State<LazyIndexedStack> createState() => _LazyIndexedStackState();
}

class _LazyIndexedStackState extends State<LazyIndexedStack> {
  late List<bool> _activated;

  @override
  void initState() {
    super.initState();
    _activated = List<bool>.filled(widget.itemCount, false);
    _activate(widget.index);
  }

  @override
  void didUpdateWidget(covariant LazyIndexedStack oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.itemCount != oldWidget.itemCount) {
      final resized = List<bool>.filled(widget.itemCount, false);
      final copyCount = widget.itemCount < _activated.length
          ? widget.itemCount
          : _activated.length;
      for (var i = 0; i < copyCount; i++) {
        resized[i] = _activated[i];
      }
      _activated = resized;
    }
    _activate(widget.index);
  }

  void _activate(int index) {
    if (index < 0 || index >= widget.itemCount) return;
    _activated[index] = true;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.itemCount == 0) return const SizedBox.shrink();
    final safeIndex = widget.index.clamp(0, widget.itemCount - 1);

    if (widget.collapseOffstageHeight) {
      return Stack(
        alignment: widget.alignment,
        textDirection: widget.textDirection,
        clipBehavior: widget.clipBehavior,
        fit: widget.sizing,
        children: List<Widget>.generate(widget.itemCount, (i) {
          if (!_activated[i]) return const SizedBox.shrink();
          final isCurrent = i == safeIndex;
          return Offstage(
            offstage: !isCurrent,
            child: TickerMode(
              enabled: isCurrent,
              child: widget.itemBuilder(context, i),
            ),
          );
        }),
      );
    }

    return IndexedStack(
      index: safeIndex,
      alignment: widget.alignment,
      textDirection: widget.textDirection,
      clipBehavior: widget.clipBehavior,
      sizing: widget.sizing,
      children: List<Widget>.generate(
        widget.itemCount,
        (i) => _activated[i]
            ? widget.itemBuilder(context, i)
            : const SizedBox.shrink(),
      ),
    );
  }
}
