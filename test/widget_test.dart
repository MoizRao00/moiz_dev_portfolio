import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moiz_dev_portfolio/main.dart';
import 'package:moiz_dev_portfolio/widgets/ui.dart';

void main() {
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);

  // Lays out the whole page at desktop and phone widths; any overflow fails the test.
  for (final size in [const Size(1440, 900), const Size(390, 844)]) {
    testWidgets('home renders at ${size.width.toInt()}px', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(tester.view.reset);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );

      await tester.pumpWidget(const PortfolioApp());
      await tester.pump();

      expect(find.text('MOIZ'), findsOneWidget); // ghost name
      expect(find.text('Z'), findsOneWidget); // hero name, letter by letter
      expect(
        find.text('Open GitHub'.toUpperCase()),
        findsOneWidget,
      ); // no email yet, so GitHub replaces the form
    });
  }

  testWidgets('a mouse-wheel notch glides instead of jumping', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SingleChildScrollView(
          child: SmoothWheel(child: SizedBox(height: 5000)),
        ),
      ),
    );
    final position = tester
        .state<ScrollableState>(find.byType(Scrollable))
        .position;
    final mouse = TestPointer(1, PointerDeviceKind.mouse)
      ..hover(const Offset(100, 100));

    await tester.sendEventToBinding(mouse.scroll(const Offset(0, 300)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(position.pixels, inExclusiveRange(0, 300)); // part way, not jumped

    await tester.pumpAndSettle();
    expect(position.pixels, 300);
  });
}
