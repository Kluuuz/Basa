import 'package:basa/core/pdf/reader_viewport.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Actual visible area wins even when the taller slice is narrow', () {
    const pages = [
      Rect.fromLTWH(0, 0, 20, 100),
      Rect.fromLTWH(0, 110, 100, 100),
    ];
    expect(
      mostVisiblePage(
        pages,
        const Rect.fromLTRB(0, 30, 100, 130),
        Axis.vertical,
      ),
      2,
    );
    expect(
      mostVisiblePage(
        pages,
        const Rect.fromLTRB(0, 100, 100, 110),
        Axis.vertical,
      ),
      isNull,
    );
  });
  test('Ties prefer the previous page, otherwise the earlier page', () {
    final pages = List.generate(
      10000,
      (i) => Rect.fromLTWH(i * 100, 0, 100, 200),
    );
    const view = Rect.fromLTWH(999850, 0, 100, 200);
    expect(mostVisiblePage(pages, view, Axis.horizontal), 9999);
    expect(
      mostVisiblePage(pages, view, Axis.horizontal, previous: 10000),
      10000,
    );
  });
}
