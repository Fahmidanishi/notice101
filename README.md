# Notice 101

A single-screen notice board built with Flutter. Students see notices, unread ones
stand out, and tapping a notice opens it in place and marks it read straight away.

## How to run
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run

Requires the latest stable Flutter (Dart 3). Mock data only, no API keys.

## Features
- Notice list with All / Unread / Exams / Classes / General filter chips and an unread count badge
- Tap a notice to expand it in place and mark it read (optimistic update)
- Mark all read, with rollback if the mock save fails
- Failed save rolls back kindly: the notice becomes unread again and a snackbar offers Retry
- Double-tap protection while a save is in flight
- Pull to refresh, skeleton loading, empty state, error state with Retry
- "You're all caught up" view in the Unread filter
- Read state survives app restart (shared_preferences)
- English and Bangla (easy_localization), light and dark mode

## Debug tools
Open the ⋮ menu → Debug tools (debug builds only). "Fail next load" and "Fail next save"
make the next call fail once, so you can see the error state and the rollback.
"Reload now" shows the loading skeleton again.

## Key decisions
- **Mock API as a Dio adapter** (answers after 5s for loads, 0.7s for saves) with the
  four endpoints from the brief. Read flags are kept in memory there and also saved locally.
- **Feature folders** (data / domain / presentation). Widgets never import the data layer.
- **Riverpod AsyncNotifier** gives loading, error and data states for free.
- **Optimistic updates roll back only the failed notice**, so a late failure
  can't overwrite other changes.
- **Pending IDs** guard against double taps.
- The read ID is saved locally only after the server call succeeds.
- `minutes_ago` in the mock JSON is turned into real dates at runtime, so "2 h ago /
  Yesterday / Mon" always looks right.
- Filtering is done locally for instant response. In the Unread filter, the notice you
  just opened stays visible until you leave it, so it doesn't vanish under your finger.
- Unread is shown by more than colour: bold title, "New" pill with a dot, thicker border,
  and read cards fade back.

## What I cut
- Swipe to mark read/unread with undo
- Attachment chip (the mock data has no link field)

## With more time
- Unit tests for rollback and double-tap protection
- An accessibility pass (larger text, screen reader checks)
- Bundle a Bangla font for consistent rendering
- Retry with backoff at the network layer

## AI usage
I used Claude to plan and generate the code, then ran, tested and reviewed it.
All prompts are in [docs/AI_PROMPTS.md](docs/AI_PROMPTS.md).

## Screenshots and recording
See the `screenshots/` folder. Screen recording: <link or file name>
