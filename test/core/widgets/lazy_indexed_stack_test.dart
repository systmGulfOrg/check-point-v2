import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:check_point_v2/core/widgets/lazy_indexed_stack.dart';

class _TabProbe extends StatefulWidget {
  const _TabProbe({required this.id, required this.onInit});

  final int id;
  final ValueChanged<int> onInit;

  @override
  State<_TabProbe> createState() => _TabProbeState();
}

class _TabProbeState extends State<_TabProbe> {
  int _counter = 0;

  @override
  void initState() {
    super.initState();
    widget.onInit(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _counter++),
      child: Text('tab-${widget.id}:$_counter'),
    );
  }
}

void main() {
  testWidgets('LazyIndexedStack builds tabs lazily and preserves state', (
    tester,
  ) async {
    final initCounts = <int, int>{};

    Widget buildHost(int index) => MaterialApp(
      home: Scaffold(
        body: LazyIndexedStack(
          index: index,
          itemCount: 3,
          itemBuilder: (_, i) => _TabProbe(
            id: i,
            onInit: (id) => initCounts[id] = (initCounts[id] ?? 0) + 1,
          ),
        ),
      ),
    );

    await tester.pumpWidget(buildHost(0));
    expect(initCounts, {0: 1});
    expect(find.text('tab-0:0'), findsOneWidget);

    await tester.tap(find.text('tab-0:0'));
    await tester.pump();
    expect(find.text('tab-0:1'), findsOneWidget);

    await tester.pumpWidget(buildHost(2));
    expect(initCounts, {0: 1, 2: 1});

    await tester.pumpWidget(buildHost(0));
    expect(initCounts, {0: 1, 2: 1});
    expect(find.text('tab-0:1'), findsOneWidget);
  });

  testWidgets(
    'LazyIndexedStack collapseOffstageHeight preserves state cleanly',
    (tester) async {
      final initCounts = <int, int>{};

      Widget buildHost(int index) => MaterialApp(
        home: Scaffold(
          body: LazyIndexedStack(
            index: index,
            itemCount: 3,
            collapseOffstageHeight: true,
            itemBuilder: (_, i) => _TabProbe(
              id: i,
              onInit: (id) => initCounts[id] = (initCounts[id] ?? 0) + 1,
            ),
          ),
        ),
      );

      await tester.pumpWidget(buildHost(1));
      expect(initCounts, {1: 1});
      await tester.tap(find.text('tab-1:0'));
      await tester.pump();

      await tester.pumpWidget(buildHost(0));
      expect(initCounts, {1: 1, 0: 1});

      await tester.pumpWidget(buildHost(1));
      expect(initCounts, {1: 1, 0: 1});
      expect(find.text('tab-1:1'), findsOneWidget);
    },
  );
}
