import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:basa/core/pdf/reader_surface.dart';
import 'package:basa/core/pdf/reader_viewport.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdfrx/pdfrx.dart';

import '../test/reader_viewport_test.dart' as geometry;
import 'fixtures.g.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  geometry.main();
  late Directory folder;
  setUpAll(() async {
    folder = await Directory.systemTemp.createTemp('basa-pdf-');
    for (final entry in fixtures.entries) {
      await File('${folder.path}/${entry.key}.pdf')
          .writeAsBytes(gzip.decode(base64Decode(entry.value)));
    }
  });
  tearDownAll(() => folder.delete(recursive: true));

  Future<PdfViewerController> open(
    WidgetTester tester,
    String name, {
    bool horizontal = true,
    int page = 1,
    PdfPasswordProvider? password,
    bool failure = false,
    ColorFilter? filter,
  }) async {
    final controller = PdfViewerController();
    var ready = false;
    final watch = Stopwatch()..start();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RepaintBoundary(
            key: const ValueKey('surface'),
            child: ReaderSurface(
              key: UniqueKey(),
              path: '${folder.path}/$name.pdf',
              controller: controller,
              initialPage: page,
              horizontal: horizontal,
              filter: filter,
              requestPassword: password ?? () async => null,
              onReady: () => ready = true,
            ),
          ),
        ),
      ),
    );
    final error = find.text('Unable to open this PDF.');
    while (!ready && error.evaluate().isEmpty && watch.elapsed.inSeconds < 30) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    debugPrint('BASA $name ready=$ready after ${watch.elapsedMilliseconds} ms');
    if (failure) {
      expect(error, findsOneWidget);
    } else {
      expect(ready, isTrue);
    }
    await tester.pump(const Duration(milliseconds: 500));
    return controller;
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 500));
  }

  Future<void> swipe(WidgetTester tester, Offset delta) async {
    await tester.fling(find.byType(PdfViewer), delta, 1100);
    await tester.pumpAndSettle(
      const Duration(milliseconds: 100),
      EnginePhase.sendSemanticsUpdate,
      const Duration(seconds: 15),
    );
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
  }

  testWidgets('300 pages, restore page 150 at 125 percent', (tester) async {
    final c = await open(tester, 'novel', page: 150);
    expect(c.pageCount, 300);
    expect(c.visibleBookPage(), 150);
    c.restorePosition((page: 150, x: 0.5, y: 0.5, zoom: 1.25));
    await tester.pumpAndSettle();
    final saved = c.capturePosition()!;
    debugPrint('BASA saved $saved');
    expect(saved.zoom, closeTo(1.25, 0.01));
    expect(saved.y, closeTo(0.5, 0.005));
    await close(tester);
    final reopened = await open(tester, 'novel');
    reopened.restorePosition(saved);
    await tester.pumpAndSettle();
    final restored = reopened.capturePosition()!;
    debugPrint('BASA restored $restored');
    expect(restored.page, 150);
    expect(restored.zoom, closeTo(1.25, 0.01));
    expect(restored.y, closeTo(0.5, 0.005));
    expect(restored.x, closeTo(0.5, 0.005));
    await close(tester);
  });

  testWidgets('pan stops, next swipe turns and fits', (tester) async {
    final c = await open(tester, 'mixed');
    c.restorePosition((page: 1, x: 0.5, y: 0.5, zoom: 1.5));
    await tester.pumpAndSettle();
    final drag = Offset(-c.viewSize.width * 0.44, 0);
    await swipe(tester, drag);
    debugPrint('BASA pan ${c.capturePosition()}');
    expect(c.visibleBookPage(), 1);
    expect(c.visibleRect.right, closeTo(c.layout.pageLayouts.first.right, 1));
    await swipe(tester, drag);
    debugPrint('BASA turn ${c.capturePosition()}');
    expect(c.visibleBookPage(), 2);
    expect(c.capturePosition()!.zoom, closeTo(1, 0.02));
    await swipe(tester, -drag);
    expect(c.visibleBookPage(), 1);
    await close(tester);
  });

  testWidgets('vertical scrolling preserves scale across pages', (
    tester,
  ) async {
    final c = await open(tester, 'novel', horizontal: false);
    c.restorePosition((page: 1, x: 0.5, y: 0.5, zoom: 1.5));
    await tester.pumpAndSettle();
    final zoom = c.currentZoom;
    for (var i = 0; i < 4 && c.visibleBookPage() == 1; i++) {
      await swipe(tester, Offset(0, -c.viewSize.height * 0.4));
    }
    debugPrint('BASA scroll ${c.capturePosition()}');
    expect(c.visibleBookPage(), greaterThan(1));
    expect(c.currentZoom, closeTo(zoom, 0.01));
    await close(tester);
  });

  testWidgets('password requested for every open, retry and cancellation', (
    tester,
  ) async {
    for (var i = 0; i < 2; i++) {
      var calls = 0;
      await open(
        tester,
        'locked',
        password: () async => ++calls == 1 ? 'wrong' : 'harbor',
      );
      expect(calls, 2);
      await close(tester);
    }
    var cancelled = false;
    await open(
      tester,
      'locked',
      failure: true,
      password: () async {
        cancelled = true;
        return null;
      },
    );
    expect(cancelled, isTrue);
    await close(tester);
  });

  testWidgets('damaged file reports an error without breaking the next open', (
    tester,
  ) async {
    await open(tester, 'damaged', failure: true);
    await close(tester);
    await open(tester, 'mixed');
    await close(tester);
  });

  testWidgets('scan renders and page color filter changes rendered pixels', (
    tester,
  ) async {
    for (final filtered in [false, true]) {
      await open(
        tester,
        'scan',
        filter: filtered
            ? const ColorFilter.matrix([
                -1,
                0,
                0,
                0,
                255,
                0,
                -1,
                0,
                0,
                255,
                0,
                0,
                -1,
                0,
                255,
                0,
                0,
                0,
                1,
                0,
              ])
            : null,
      );
      final surface = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(const ValueKey('surface')),
      );
      final expected = filtered ? 10 : 245;
      int? red;
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 200));
        final image = await surface.toImage(pixelRatio: 0.5);
        final bytes = await image.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        );
        red = bytes!.getUint8(
          ((image.height ~/ 4) * image.width + image.width ~/ 2) * 4,
        );
        image.dispose();
        if ((red - expected).abs() < 6) break;
      }
      debugPrint('BASA scan filtered=$filtered red=$red');
      expect(red, closeTo(expected, 5));
      await close(tester);
    }
  });
}
