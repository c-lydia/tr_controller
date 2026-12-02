import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tr_controller/main.dart';

void main() {
  testWidgets('connect toggles demo states without mission controls', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Not connected · UI prototype'), findsOneWidget);
    expect(find.text('—'), findsNWidgets(4));
    await tester.tap(find.text('Connect'));
    await tester.pumpAndSettle();
    expect(find.text('Demo connected · UI prototype'), findsOneWidget);
    expect(find.text('IDLE'), findsNWidgets(3));
    expect(find.text('WAITING'), findsOneWidget);
    await tester.tap(find.text('Disconnect'));
    await tester.pumpAndSettle();
    expect(find.text('—'), findsNWidgets(4));
    expect(find.text('Start'), findsNothing);
    expect(find.text('Stop'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('landscape shows both waypoint columns without scrolling', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.byType(Scrollable), findsNothing);
    expect(find.text('Initial approach').hitTestable(), findsOneWidget);
    expect(find.text('Drop-off').hitTestable(), findsOneWidget);
    final first = tester.getRect(
      find.byKey(const ValueKey('waypoint-column-0')),
    );
    final second = tester.getRect(
      find.byKey(const ValueKey('waypoint-column-1')),
    );
    expect(first.right, lessThan(second.left));
    expect(first.top, second.top);
    expect(find.text('Connect').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final size in [const Size(320, 568), const Size(800, 360)]) {
    testWidgets('phone UI supports enlarged text at $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.8;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      expect(find.text('Connect').hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
