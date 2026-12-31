# BASA Android PDF engine evaluation

On 2026-12-31 we exercised pdfrx 3.9.2 on a disposable API 37 Android emulator in airplane mode. The test mounts the same local-file surface for each document. The Home, Library and Settings shell remains unchanged.

| Check | Result | Evidence |
| --- | --- | --- |
| Offline novel and resume | Pass | Opened 300 pages, closed the viewer and restored a fresh controller to page 150 with viewport center (0.5, 0.5) and 1.25× page fit. |
| Pan boundary | Pass | At 1.5×, the first left swipe reached the right edge within one document unit and stayed on page 1. |
| Separate swipe and zoom reset | Pass after fix | The first run retained 1.5×. BASA now refits after a horizontal gesture changes pages. The rerun reached landscape page 2 at 1.0× and swiped back to page 1. |
| Visible area | Pass | A wider slice won by area, a gap yielded no page and a tie in a 10,000-page layout retained the previous page or fell back to the earlier one. |
| Continuous vertical layout | Pass | Scrolling crossed pages while preserving the original scale within 0.01. |
| Protected file | Pass | Each of two opens invoked the password provider twice after a wrong first answer. Cancelling a third open returned a controlled error. |
| Damaged file | Pass | A truncated PDF showed the error state. The mixed-size PDF opened immediately afterward. |
| Illustrated scan and filter | Pass | The sampled red channel of a 1600 × 3200 illustration changed from 245 to 10 under inversion. |

## Reproduce

From the Flutter project, run `flutter pub get`, put the test device in airplane mode and run `flutter test integration_test/reader_test.dart --no-pub -d DEVICE_ID --reporter expanded`. Use a disposable emulator because the integration runner installs a test application. The five synthetic fixtures ship only with the tests. To regenerate them, run `python tool/reader_fixtures.py` with ReportLab and Pillow installed.

Visible-page selection uses binary search on sequential layouts, then compares intersection areas for candidate pages. Restore uses a one-based page number, normalized viewport center and zoom relative to page fit. Only the test harness retains the saved position between viewer instances.

This evaluation covers callbacks and rendered output. Password dialog design, durable storage, process restart, physical-device performance and release profiling remain outside this test.
