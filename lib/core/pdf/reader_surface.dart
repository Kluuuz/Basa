import 'package:flutter/widgets.dart';
import 'package:pdfrx/pdfrx.dart';

import 'reader_viewport.dart';

/// Local rendering boundary. The caller owns password UI and session state.
class ReaderSurface extends StatefulWidget {
  const ReaderSurface({
    super.key,
    required this.path,
    required this.controller,
    required this.requestPassword,
    required this.onReady,
    this.horizontal = true,
    this.filter,
    this.initialPage = 1,
  });
  final String path;
  final PdfViewerController controller;
  final PdfPasswordProvider requestPassword;
  final VoidCallback onReady;
  final bool horizontal;
  final ColorFilter? filter;
  final int initialPage;

  @override
  State<ReaderSurface> createState() => _ReaderSurfaceState();
}

class _ReaderSurfaceState extends State<ReaderSurface> {
  int? _gesturePage;

  void _finishTurn() {
    final start = _gesturePage;
    _gesturePage = null;
    if (start == null || !mounted || !widget.controller.isReady) return;
    final page = widget.controller.visibleBookPage();
    if (page != null && page != start) {
      widget.controller.restorePosition((
        page: page,
        x: 0.5,
        y: 0.5,
        zoom: 1.0,
      ));
    }
  }

  @override
  Widget build(BuildContext context) => PdfViewer.file(
    widget.path,
    controller: widget.controller,
    passwordProvider: widget.requestPassword,
    initialPageNumber: widget.initialPage,
    params: PdfViewerParams(
      onInteractionStart: widget.horizontal
          ? (_) {
              _gesturePage = widget.controller.visibleBookPage();
            }
          : null,
      onAnimationEnd: widget.horizontal ? _finishTurn : null,
      layoutStrategy: SequentialPagesLayout(
        scrollDirection: widget.horizontal ? Axis.horizontal : Axis.vertical,
        fitMode: widget.horizontal ? PdfFitMode.fit : PdfFitMode.fill,
        margin: 0,
      ),
      paging: widget.horizontal ? const PdfPaging() : null,
      pageImageColorFilter: widget.filter,
      onViewerReady: (_, _) => widget.onReady(),
      errorBannerBuilder: (_, _, _, _) =>
          const Center(child: Text('Unable to open this PDF.')),
    ),
  );
}
