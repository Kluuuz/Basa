<h1 align="center">
  <img src="docs/images/basa-banner.svg" width="100%" alt="BASA — An offline PDF library for Android">
</h1>

<p align="center">
  <a href="#what-is-basa">Overview</a> ·
  <a href="#planned-features">Features</a> ·
  <a href="#tech-stack">Tech stack</a> ·
  <a href="#getting-started">Getting started</a> ·
  <a href="#roadmap">Roadmap</a>
</p>

## What is BASA?

BASA is a Flutter project for readers who keep novels, letters, and notes as PDFs on their Android phones. The goal is simple. Pick up exactly where you stopped, revisit favorite pages, and organize your library without rearranging folders.

> **Project status** — Planning and UI design are complete. The current build runs the Flutter counter demo. The screens below show the approved design for the first release.

![BASA design concepts showing Continue Reading on Home, a three-column Library and the full-screen PDF reader](docs/images/basa-preview.svg)

<p align="center"><sub>Home · Library · Reader &nbsp; — &nbsp; Design previews with sample books</sub></p>

## Planned features

### A bookmark that keeps your place

Imagine stopping halfway down page **150** and revisiting a favorite scene on page **42**. Close the bookmark preview to return to the exact spot and zoom on page 150. Choose **Continue from here** to start reading from page 42 instead.

| In the reader | How it works |
| --- | --- |
| Reading progress | The most visible page counts once after three seconds. Skipping ahead, rereading and previewing bookmarks won’t inflate your progress. |
| Page navigation | Swipe horizontally to turn pages or scroll continuously. Jump to a page number or filter the current book’s bookmarked pages. |
| Reading comfort | Adjust brightness and warmth, switch between Original, Sepia and Dark, and save preferences for individual books. |

### A library you control

- **Choose what goes in.** Select one or more PDFs, review duplicates and check storage needs. BASA won’t scan your device automatically.
- **Keep the original intact.** Read from a private copy that stays available if you move the original. Customize display titles and covers inside BASA.
- **Find a book your way.** Switch between a bookshelf and a list. Assign multiple categories, then search within a category by title, original filename or category name.

### Offline by design

Protected PDFs will use a locked cover and ask for the password each time you open them. BASA won’t save PDF passwords.

Export books, bookmarks, reading history and preferences to a local backup with optional password protection. Restoring will merge categories and bookmarks, preserve current titles and covers, and keep the latest reading position.

## Tech stack

| Layer | Planned technology |
| --- | --- |
| Android app | Flutter and Dart |
| Architecture | Feature-first MVVM with Riverpod |
| PDF rendering | pdfrx |
| Local data | Drift with SQLite for metadata and app-private storage for files |

See [pubspec.yaml](pubspec.yaml) for the dependencies currently declared in the starter project.

## Getting started

Use a Flutter SDK that satisfies the Dart constraint in [pubspec.yaml](pubspec.yaml). Start an Android emulator or connect an Android device with USB debugging enabled. Run these commands from the repository root to launch the starter project.

```sh
flutter pub get
flutter run
```

## Roadmap

| Phase | Milestone |
| --- | --- |
| 01–02 | Build the app shell and validate PDF gestures, zoom and position restoration on Android. |
| 03–04 | Implement private storage, PDF import, Home and Library. |
| 05–06 | Connect the reader, bookmarks, progress tracking and comfort controls. |
| 07–08 | Add local backups, recovery, onboarding and Settings. |
| 09 | Test offline workflows, accessibility, performance and data recovery before release. |

<p align="center"><a href="#what-is-basa">Back to overview ↑</a></p>
