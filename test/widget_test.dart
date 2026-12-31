import 'package:basa/app/basa_app.dart';
import 'package:basa/features/settings/data/appearance_repository.dart';
import 'package:basa/shared/widgets/section_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final width in [320.0, 360.0, 390.0, 430.0, 720.0]) {
    testWidgets('Centered home and accessible tabs at width $width', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 640);
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(const ProviderScope(child: BasaApp()));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Light cream'));
      await tester.tap(find.text('Light cream'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      for (final target in [
        find.byKey(const ValueKey('welcome-book')),
        find.text('Welcome to BASA'),
        find.byType(ImportButton),
      ]) {
        expect(tester.getCenter(target).dx, closeTo(width / 2, 0.5));
      }
      for (final tab in ['Library', 'Settings', 'Home']) {
        await tester.tap(find.text(tab).last);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
  }

  testWidgets('Switch themes through injected repository and navigate', (
    tester,
  ) async {
    final repository = SessionAppearanceRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appearanceRepositoryProvider.overrideWithValue(repository)],
        child: const BasaApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(repository.current, Appearance.purple);
    for (final option in [
      Appearance.purple,
      Appearance.cream,
      Appearance.purple,
    ]) {
      await tester.tap(find.text('Settings').last);
      await tester.pumpAndSettle();
      await tester.tap(
        find.text(option == Appearance.purple ? 'Deep purple' : 'Light cream'),
      );
      await tester.pumpAndSettle();
      expect(repository.current, option);
      for (final tab in ['Settings', 'Library', 'Home']) {
        await tester.tap(find.text(tab).last);
        await tester.pumpAndSettle();
        expect(
          Theme.of(tester.element(find.byType(Scaffold))).brightness,
          option == Appearance.purple ? Brightness.dark : Brightness.light,
        );
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      }
    }
    await tester.tap(find.text('Add PDF'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Phase 4'), findsOneWidget);
  });
}
