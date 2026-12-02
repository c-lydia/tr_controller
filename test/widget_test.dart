import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tr_controller/main.dart';
import 'package:tr_controller/widgets/waypoint_mission.dart';

void main() {
  for (final size in <Size>[
    const Size(935, 376),
    const Size(1280, 720),
    const Size(390, 844),
    const Size(360, 800),
    const Size(320, 568),
    const Size(240, 320),
    const Size(800, 360),
    const Size(935, 200),
    const Size(500, 164),
  ]) {
    testWidgets(
      'mission is the main screen with accessible controls at $size',
      (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await tester.pumpWidget(const MyApp());
        await tester.pumpAndSettle();
        expect(find.byType(WaypointMission), findsOneWidget);
        expect(find.text('Connect').hitTestable(), findsOneWidget);
        expect(find.byType(Image), findsNothing);
        expect(find.byType(InteractiveViewer), findsNothing);
        expect(find.byTooltip('Controller settings'), findsNothing);
        expect(find.byType(Scrollable), findsNothing);
        await tester.tap(find.byType(DropdownButton<String>));
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.text('skyblock.yaml · 8 waypoints'),
          80,
          scrollable: find.byType(Scrollable).last,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('skyblock.yaml · 8 waypoints'));
        await tester.pumpAndSettle();
        expect(
          tester
              .widget<WaypointMission>(find.byType(WaypointMission))
              .route
              .label,
          'Skyblock pickup',
        );
        expect(find.byType(Image), findsNothing);
        expect(find.text('Connect').hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      },
    );
  }
}
