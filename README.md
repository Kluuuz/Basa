# BASA

**An offline PDF reader and personal library for Android.**

## What is BASA?

BASA is designed for people who read downloaded novels, letters, and notes on their phones. It brings your reading position, favorite pages, and categories together so you can organize books without rearranging folders.

Imagine stopping halfway down page 150, then revisiting a favorite scene on page 42. Close the preview and BASA will take you back to the same spot on page 150, at the same zoom. Choose **Continue from here** to make page 42 your new reading position.

> **Project status** — Planning and UI design are complete. The repository currently contains a Flutter counter demo. The reader and library features below are planned for the first release.

## Planned features

### Build your library

- Choose one or more PDFs with Android’s file picker. BASA will only import files you select and will never scan your storage automatically.
- Review duplicates and storage requirements before importing. Keep a private copy so moving the original won’t interrupt your reading.
- Browse a three-column bookshelf or a list. Assign multiple categories to a book and search within a category by title, original filename, or category name.
- Rename books and customize covers without editing the original PDFs.

### Read at your own pace

- Resume at the saved page, scroll position, and zoom level.
- Switch between horizontal page turns and continuous vertical scrolling.
- Find favorite pages through each book’s **Bookmarked Pages** filter.
- Track progress by counting each page once after it’s the most visible page for three seconds. Skipped pages and temporary bookmark previews won’t increase progress.
- Adjust brightness, warmth, and page colors. Choose Original, Sepia, or Dark and override your defaults for individual books.

### Keep your data local

- Open protected PDFs with a password each time. BASA will show a generic locked cover and won’t save PDF passwords.
- Export the library, reading history, bookmarks, and preferences to a local backup with optional password protection.
- Merge a backup into an existing library while keeping current titles and covers, combining bookmarks and categories, and restoring the latest reading position.

## Tech stack

| Area | Technology |
| --- | --- |
| Platform | Android |
| Framework and language | Flutter and Dart |
| Architecture | Feature-first MVVM |
| State management | Riverpod |
| Local database | Drift with SQLite |
| PDF rendering | pdfrx |
| File storage | App-private storage |

The table describes the approved architecture. See [pubspec.yaml](pubspec.yaml) for the dependencies currently declared in the project.

## Run the starter project

Use a Flutter SDK that satisfies the Dart constraint in [pubspec.yaml](pubspec.yaml). Start an Android emulator or connect an Android device with USB debugging enabled. From the repository root, run the following commands.

```sh
flutter pub get
flutter run
```

## Development roadmap

1. Build the app shell and design system.
2. Validate PDF gestures, zoom, and position restoration on Android.
3. Implement private storage, the local database, and library management.
4. Connect the reader, bookmarks, progress tracking, and comfort controls.
5. Add backup and recovery, onboarding, and settings.
6. Test offline workflows, accessibility, performance, and data recovery before release.
