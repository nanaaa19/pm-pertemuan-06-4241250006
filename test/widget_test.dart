// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:pm_pertemuan_06_4241250006/main.dart';

void main() {
  testWidgets('shows the destination list', (WidgetTester tester) async {
    await tester.pumpWidget(const WisataApp());
    await tester.pumpAndSettle();

    expect(find.text('Wisata Akhir Pekan'), findsOneWidget);
    expect(find.text('Danau Toba'), findsOneWidget);
  });

  testWidgets('keeps the destination grid responsive without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 800);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const WisataApp());

    const widths = <double>[360, 599, 600, 839, 840, 899, 900, 1280];
    for (final width in widths) {
      tester.view.physicalSize = Size(width, 800);
      await tester.pumpAndSettle();

      final grid = tester.widget<GridView>(find.byType(GridView));
      final delegate =
          grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
      final gridWidth = tester.getSize(find.byType(GridView)).width;
      final expectedColumns = gridWidth < 600
          ? 2
          : gridWidth < 900
          ? 3
          : 4;

      expect(delegate.crossAxisCount, expectedColumns);
      expect(
        find.byType(NavigationBar),
        width < 840 ? findsOneWidget : findsNothing,
      );
      expect(
        find.byType(NavigationRail),
        width >= 840 ? findsOneWidget : findsNothing,
      );
      expect(tester.takeException(), isNull);
    }

    await tester.tapAt(tester.getCenter(find.byType(KartuDestinasi).first));
    await tester.pumpAndSettle();
    expect(find.text('Tips'), findsOneWidget);

    const detailWidths = <double>[360, 699, 700, 839, 840, 1280];
    for (final width in detailWidths) {
      tester.view.physicalSize = Size(width, 800);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }

    GoRouter.of(tester.element(find.byType(DetailDestinasi)))
        .go('/destinasi/tidak-ada');
    await tester.pumpAndSettle();
    expect(find.text('Halaman tidak ditemukan'), findsOneWidget);
  });
}
