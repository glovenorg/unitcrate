import 'package:flutter_test/flutter_test.dart';
import 'package:unitcrate/main.dart';

void main() {
  testWidgets('home lists categories', (WidgetTester tester) async {
    await tester.pumpWidget(const UnitCrateApp());

    expect(find.text('UnitCrate'), findsOneWidget);
    expect(find.text('Choose a category'), findsOneWidget);
    expect(find.text('Length'), findsOneWidget);
  });

  testWidgets('opening Length converts metres to feet', (WidgetTester tester) async {
    await tester.pumpWidget(const UnitCrateApp());

    await tester.tap(find.text('Length'));
    await tester.pumpAndSettle();

    expect(find.text('Result'), findsOneWidget);
    expect(find.text('3.28084'), findsWidgets);
  });

  testWidgets('swapping units reverses the conversion', (WidgetTester tester) async {
    await tester.pumpWidget(const UnitCrateApp());

    await tester.tap(find.text('Length'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Swap units'));
    await tester.pumpAndSettle();

    expect(find.text('0.3048'), findsWidgets);
  });
}
