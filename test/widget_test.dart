import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moiz_dev_portfolio/main.dart';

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

      expect(find.text('MOIZ'), findsNWidgets(2));
      expect(
        find.text('Open GitHub'.toUpperCase()),
        findsOneWidget,
      ); // no email yet, so GitHub replaces the form
    });
  }
}
