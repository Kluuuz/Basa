import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:pdfrx/pdfrx.dart';

/// Page-relative coordinates survive changes in PDF page dimensions.
typedef ReaderPosition = ({int page, double x, double y, double zoom});

/// Sequential layouts have ordered, non-overlapping page intervals.
/// Skip off-screen pages by binary search instead of scanning a whole book.
int? mostVisiblePage(List<Rect> pages, Rect view, Axis axis, {int? previous}) {
  final horizontal = axis == Axis.horizontal;
  var lo = 0;
  var hi = pages.length;
  while (lo < hi) {
    final mid = (lo + hi) ~/ 2;
    final before = horizontal
        ? pages[mid].right <= view.left
        : pages[mid].bottom <= view.top;
    if (before) {
      lo = mid + 1;
    } else {
      hi = mid;
    }
  }
  int? winner;
  double best = 0;
  for (var i = lo; i < pages.length; i++) {
    final p = pages[i];
    if (horizontal ? p.left >= view.right : p.top >= view.bottom) break;
    final visible = p.intersect(view);
    if (visible.isEmpty) continue;
    final area = visible.width * visible.height;
    if (area > best || (area == best && i + 1 == previous)) {
      winner = i + 1;
      best = area;
    }
  }
  return winner;
}

extension ReaderViewport on PdfViewerController {
  int? visibleBookPage({int? previous}) => mostVisiblePage(
    layout.pageLayouts,
    visibleRect,
    layout.primaryAxis ?? Axis.vertical,
    previous: previous,
  );

  double fitFor(Rect page) =>
      math.min(viewSize.width / page.width, viewSize.height / page.height);

  ReaderPosition? capturePosition({int? previous}) {
    final number = visibleBookPage(previous: previous);
    if (number == null) return null;
    final rect = layout.pageLayouts[number - 1];
    final center = visibleRect.center;
    return (
      page: number,
      x: ((center.dx - rect.left) / rect.width).clamp(0.0, 1.0),
      y: ((center.dy - rect.top) / rect.height).clamp(0.0, 1.0),
      zoom: currentZoom / fitFor(rect),
    );
  }

  /// Call after onViewerReady, when page geometry is available.
  void restorePosition(ReaderPosition position) {
    final rect = layout.pageLayouts[position.page - 1];
    final center =
        rect.topLeft +
        Offset(rect.width * position.x, rect.height * position.y);
    value = calcMatrixFor(
      center,
      zoom: (fitFor(rect) * position.zoom).clamp(minScale, maxScale),
    );
  }
}
