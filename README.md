# Notice 101

A single-screen notice board application built with Flutter. It helps students stay updated with academic notices, identify unread announcements, and read notice details without leaving the main screen.

## Technology Stack

- Flutter 3.38.8 / Dart 3.10.7
- Riverpod (with code generation) for state management
- go_router for routing
- Dio (with a mock adapter) for API handling
- Freezed for immutable models and state
- Easy Localization for English and Bangla
- Shared Preferences for local persistence

## Features

- Notice list with All, Unread, Exams, Classes, and General filters.
- Unread count badge in the header.
- Unread notices are clearly highlighted: bold title, a "New" label, a thicker border, and read notices fade back.
- Tap a notice to expand its full content in place and mark it as read immediately.
- Optimistic updates with rollback when saving fails.
- Retry option through a snackbar after a failed save.
- Mark all notices as read, with the same rollback behavior.
- Double-tap protection while a save is in progress.
- Pull-to-refresh.
- Loading skeleton, empty state, and error state with Retry.
- Friendly "You're all caught up" message in the Unread filter.
- Read status persists after an app restart.
- English and Bangla language support (switch from the ⋮ menu).
- Light and dark themes.

## How to Run

Make sure Flutter is installed and configured.

```bash
git clone https://github.com/Fahmidanishi/notice101.git
cd notice101
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Tested with Flutter 3.38.8 and Dart 3.10.7. The project uses mock data only and needs no API keys.

## Debug Tools

Open the **⋮ menu → Debug tools** (available in debug builds only):

- **Fail next load:** makes the next load fail once, to show the error state.
- **Fail next save:** makes the next save fail once, to show the rollback and snackbar.
- **Reload now:** starts a fresh load, to show the loading skeleton again.

To see the error screen: turn on "Fail next load", tap "Reload now", wait for the load to fail, then tap Retry.

## Architecture and Key Decisions

- **Feature-based structure:** `features/notices/{data,domain,presentation}`. Screens never import the data layer.
- **Repository pattern:** the UI depends on a repository interface in the domain layer, not on Dio or storage.
- **Mock API as a Dio adapter:** it serves the four endpoints from the brief, keeps read flags in memory, and answers loads after 5 seconds so the skeleton is visible.
- **Riverpod AsyncNotifier:** gives loading, error, and data states directly.
- **Optimistic updates with per-item rollback:** only the notice whose save failed goes back to unread, so a late failure cannot undo other changes.
- **Double-tap protection:** notices with a save in progress are tracked, and repeated taps are ignored.
- **Read state is saved locally only after the server call succeeds**, so the local copy and the server never disagree.
- **Unread filter behavior:** the notice you just opened stays visible until you leave it, so it does not disappear under your finger.
- **Relative dates:** the mock JSON stores `minutes_ago`, and the mock API turns it into real dates at runtime, so labels like "2 h ago", "Yesterday" and "Mon" always look right.
- **Localization:** all user-facing text lives in the English and Bangla translation files.
- **Theme:** colors and spacing come from the theme, with light and dark modes.

## What I Cut

- Swipe actions for marking notices as read or unread (with undo).
- Attachment chip (the mock data has no link field).

## What I Would Do With More Time

- Unit tests for rollback and double-tap protection.
- Accessibility pass and screen-reader testing.
- Bundle a Bangla font for consistent rendering across devices.
- Retry with backoff at the network layer.

## Screenshots

## Screenshots

### Notice opened (in place)
![Notice opened](screenshots/02_notice_opened.jpeg)

### Bangla
![Bangla](screenshots/08_bangla.jpeg)

### Filter views

| Classes | Exams |
|---|---|
| ![Classes](screenshots/extra_classes_filter.jpeg) | ![Exams](screenshots/extra_exams_filter.jpeg) |

| General | Unread |
|---|---|
| ![General](screenshots/extra_general_filter.jpeg) | ![Unread](screenshots/extra_unread_filter.jpeg) |

## Screen Recording

[Watch the 30-second demo](demo/screen_recording/demo_recording.mp4)

## AI Usage

I used Claude (Anthropic) to help plan the architecture, write the code and debug it. I ran the app on an Android phone, tested each state (loading, empty, error, rollback) and read through the code. All prompts are listed in [docs/AI_PROMPTS.md](docs/AI_PROMPTS.md).