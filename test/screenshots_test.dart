// Generates real Play Store screenshots from the shipped UI at 1080x1920.
//
// Run with:
//   flutter test --update-goldens test/screenshots_test.dart
//
// The goldens are ordinary PNG files written under test/goldens/. This is a
// developer tool, not an assertion test, so it is excluded from the default
// test run by the `screenshots` tag below.
@Tags(<String>['screenshots'])
library;

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unitcrate/main.dart';

String get _fontDir {
  final root = Platform.environment['FLUTTER_ROOT'] ?? r'D:\dev\flutter';
  return '$root/bin/cache/artifacts/material_fonts'.replaceAll('\\', '/');
}

Future<void> _loadFont(String family, List<String> fileNames) async {
  final loader = FontLoader(family);
  for (final name in fileNames) {
    final bytes = await File('$_fontDir/$name').readAsBytes();
    loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await _loadFont('Roboto', <String>[
      'roboto-regular.ttf',
      'roboto-medium.ttf',
      'roboto-bold.ttf',
      'roboto-black.ttf',
    ]);
    await _loadFont('MaterialIcons', <String>['materialicons-regular.otf']);
  });

  Future<void> setPhoneSurface(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('screenshot: home', (WidgetTester tester) async {
    await setPhoneSurface(tester);
    await tester.pumpWidget(const UnitCrateApp());
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(UnitCrateApp),
      matchesGoldenFile('goldens/home-1080x1920.png'),
    );
  });

  testWidgets('screenshot: converter', (WidgetTester tester) async {
    await setPhoneSurface(tester);
    await tester.pumpWidget(const UnitCrateApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Length'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '12');
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(UnitCrateApp),
      matchesGoldenFile('goldens/converter-1080x1920.png'),
    );
  });

  testWidgets('screenshot: privacy', (WidgetTester tester) async {
    await setPhoneSurface(tester);
    await tester.pumpWidget(const UnitCrateApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('About and privacy'));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(UnitCrateApp),
      matchesGoldenFile('goldens/privacy-1080x1920.png'),
    );
  });
}
