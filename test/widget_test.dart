// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:pm_pertemuan_06_4241250006/main.dart';

void main() {
  testWidgets('shows the destination list', (WidgetTester tester) async {
    await tester.pumpWidget(const WisataApp());
    await tester.pumpAndSettle();

    expect(find.text('Wisata Akhir Pekan'), findsOneWidget);
    expect(find.text('Danau Toba'), findsOneWidget);
  });
}
