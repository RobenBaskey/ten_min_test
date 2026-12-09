# Notice 101

A small school notice board on one screen. Unread notices stand out. Tapping a notice opens it in place and marks it read straight away, and if that save fails the change is undone kindly, with a Retry.

English and Bangla, light and dark mode. Mock data only: nothing leaves the device.

| Notices | Opened in place | Save failed (rollback) |
|---|---|---|
| ![Notices](docs/screenshots/01_notices.png) | ![Opened](docs/screenshots/02_opened.png) | ![Rollback](docs/screenshots/03_rollback.png) |

| Loading | Empty | Error |
|---|---|---|
| ![Loading](docs/screenshots/04_loading.png) | ![Empty](docs/screenshots/05_empty.png) | ![Error](docs/screenshots/06_error.png) |

More screens (caught up, swipe, category filter, attachment, Bangla, dark) are in [docs/screenshots](docs/screenshots). Screen recording: [docs/recording.mp4](docs/recording.mp4).

---

## How to run

Needs Flutter **3.50** (stable) with Dart **3.14**.

```bash
flutter pub get
flutter run
```

Generated files (`*.g.dart`, `*.freezed.dart`, `locale_keys.g.dart`) are committed, so the app runs without code generation. After changing a model, provider or translation file, regenerate:

```bash
dart run build_runner build
dart run easy_localization:generate -S assets/translations -f keys -O lib/core/l10n -o locale_keys.g.dart
```

Checks:

```bash
flutter analyze          # no issues
dart format --set-exit-if-changed lib test
flutter test             # 34 tests
```

### Seeing every state

The mock API never fails on its own. In debug and profile builds, the **🐞 button** in the app bar opens three one-shot switches. Each fires once, then turns itself off:

| To see | Do this |
|---|---|
| **Loading** | Start the app or tap Retry. Loads take 5 seconds, so the skeletons stay visible. |
| **Empty** | 🐞 → *Return an empty list on the next load* → *Reload now*. Or do it the brief's way: in `mock_notice_server.dart`, `_getNotices()`, comment out the `'notices':` line and uncomment the one below it. |
| **Error** | Turn on airplane mode (or turn off Wi-Fi and mobile data), then pull to refresh or tap Retry. Turn it off and tap Retry to recover. Or use 🐞 → *Fail the next load* → *Reload now*. |
| **Rollback** | 🐞 → *Fail the next save*, then open an unread notice or tap *Mark all read*. |
| **Caught up** | Read everything, then pick the *Unread* chip. |

Read state survives a restart. To start fresh, clear the app's storage (Android: *Settings → Apps → ten_min → Storage → Clear storage*).

Language and theme are in the **⋮** menu. Both choices are saved.

---

## What it does

- **List.** Notices are newest first and show a category icon, a relative time and the category.
  - **Unread does not rely on colour alone:** an unread card has a bold title, a **"New"** text label and an accent bar, and screen readers hear "Unread". Read cards fade back.
- **Open in place.** Tapping a card expands it to show the full text; one card is open at a time. Opening an unread notice marks it read at once and the badge counts down before the server answers.
- **Optimistic saves with rollback.** If a save fails, the notice turns unread again and a snackbar says *"Couldn't mark as read · Retry"*. No raw error is ever shown.
  - *Mark all read* works the same way. If its save fails, exactly the notices it changed go back to unread.
- **Double-tap protection.** Two taps on one card within 400 ms count as one, so a double tap doesn't open and close the card. While a save for a notice is still on its way, further saves for it are ignored.
- **Filters.** The chips are *All*, *Unread* (with the unread count badge) and the three categories *Exams*, *Classes*, *General* (bonus).
  - When a filter leaves nothing to show, a friendly message appears; *Unread* says "You're all caught up".
- **Pull to refresh** keeps the list on screen while it reloads. If the refresh fails, the list stays and a snackbar says so.
- **States.** Loading shows skeletons; empty and error each have their own view, and the error view has a Retry button.
- **Swipe to mark read or unread, with Undo** (bonus). The card springs back and a snackbar offers Undo. Screen readers get the same action as a custom accessibility action.
- **Attachment chip** (bonus). A closed notice with a link shows a 📎; an open one shows *Attachment · example.com*, which opens in the browser.
- **Bangla and English** with easy_localization. Every on-screen string comes from `assets/translations/`, and numbers and times use Bangla digits in Bangla (২ ঘণ্টা আগে).
- **Light and dark mode** built from the brief's palette. Colours and spacing come only from the theme.

---

## Architecture

```
lib/
  main.dart                     loads prefs + translations, starts the app
  app/
    app.dart                    MaterialApp.router, theme, locale
    router.dart                 go_router, one route
    di.dart                     binds domain interfaces to data implementations
  core/
    theme/                      palette, light/dark ThemeData, AppSpacing + NoticePalette extensions
    l10n/                       locales, generated key constants, relative time
    settings/                   saved theme mode
    storage/                    SharedPreferences provider
    riverpod/                   noRetry
  features/notices/
    domain/                     Notice, NoticeCategory, NoticeFailure,
                                NoticeRepository + DebugControls interfaces
    data/
      mock/                     MockNoticeServer (the fake backend),
                                MockNoticeAdapter (Dio HttpClientAdapter)
      dto/                      JSON models (freezed + json_serializable)
      notice_repository_impl.dart
      read_state_cache.dart     read flags in shared_preferences
    presentation/
      notices_screen.dart
      controllers/              NoticesController, filter, events
      widgets/
assets/
  mock/notices.json             12 fictional notices, English + Bangla
  translations/en.json, bn.json
```

**Screens never import the data layer.** `domain/` declares `noticeRepositoryProvider` and `debugControlsProvider` as stubs; `app/di.dart` replaces them with the data implementations when the app starts. It is the only file outside `data/` that imports `data/`.

**A request's path:**

```
NoticesScreen → NoticesController → NoticeRepository (interface)
  → NoticeRepositoryImpl → Dio → MockNoticeAdapter (waits, checks connectivity)
  → MockNoticeServer (in-memory notices and read flags)
```

The repository then merges the read flags saved on the device over the server's answer, and turns every error into a `NoticeFailure`.

### Mock API

| Call | Returns |
|---|---|
| `GET /notices` | `200 { server_time, notices: [...] }` |
| `GET /notices?filter=unread` | same shape, unread only |
| `POST /notices/{id}/read` | `200 { id, is_read: true }` |
| `POST /notices/{id}/unread` | `200 { id, is_read: false }`. **Added** for the swipe bonus. |
| `POST /notices/read-all` | `200 { updated: <count> }` |

---

## Key decisions

- **Dio with a mock `HttpClientAdapter`** rather than a fake repository. The repository uses Dio exactly as it would against a real server, including status codes and error mapping. Swapping in a real backend means replacing the adapter, nothing else.
- **Delays.** Loads take **5 s**, as the brief's states section asks, so the skeletons can be checked. Saves take **0.8 s**: the UI updates before the answer anyway, and a short wait keeps the rollback demo quick. Both are set in `mock_api_config.dart`.
- **Airplane mode really shows the error state.** The adapter checks `connectivity_plus` after its delay and throws a Dio connection error when every network interface is down.
- **Read state lives in two places, as the brief asks.**
  - The mock server keeps flags in memory, so the next GET reflects a save.
  - `ReadStateCache` saves flags in shared_preferences, written only after the server accepts a save. On load they override the server's flags.
  - The mock server starts from the seed file again on every launch, so the device copy is what makes read state survive a restart.
- **Dates stay fresh.** The brief's `published_at` is a time of day only, but the wireframes show "2 h ago", "Yesterday" and "Mon". The seed file uses full timestamps plus a `seed_time`, and the server shifts every date by the time since then. "2 h ago" in the file is "2 h ago" whenever the app runs. Relative times are measured against `server_time`, not the phone's clock.
- **The Unread filter works on the device**, from one `GET /notices`. Filtering on the server would make a notice vanish the moment it is tapped, before it could open. The open notice stays in the Unread list until it's closed. The `?filter=unread` endpoint is still implemented and tested in the repository.
- **One controller owns every change** (`NoticesController`, an async notifier with codegen).
  - Optimistic updates, rollback, the double-tap window, the saves-in-progress set and the "keep unsaved changes during a refresh" merge all live there and are unit-tested.
  - Snackbars are driven by one-off events from a small `NoticeEvents` provider, so the controller never touches a `BuildContext`.
- **Riverpod 3 specifics.**
  - Failed providers are retried automatically by default, which would hide the error screen, so the controller uses `retry: noRetry`.
  - Assigning `AsyncLoading` or `AsyncError` keeps the previous data, so the screen checks *loading → error → data* in that order.
- **Undo after a swipe** waits for the swipe's own save to finish before reverting, so a quick Undo is never swallowed by the double-save guard. The cost is up to about 0.8 s before Undo shows.
- **Retry snackbars leave on their own after 6 s.** With an action, this Flutter version keeps snackbars up until dismissed. A failure snackbar is also cleared as soon as a later save succeeds, so it never contradicts the screen.
- **`package:material_ui`.** Flutter 3.50 deprecates `package:flutter/material.dart` in favour of `package:material_ui`, which go_router already uses, so the whole app uses it. easy_localization's default delegate list still pulls in the old framework Material localizations, so `app.dart` builds the list itself.
- **`context.tr(...)` everywhere.** Plain `.tr()` doesn't make a widget depend on the locale, so some text stayed in the old language after a live switch. This showed up on the device.
- **Typed translation keys** (`LocaleKeys`) are generated from `en.json`, so a mistyped key fails at compile time.
- **The mock data was cleaned up.** The brief shows 5 notices and asks for 12; the other 7 are made up in the same style, and 5 notices carry links. Some Bangla text in the brief was garbled by PDF copying and was retyped.

## What I cut

- **No real backend, auth or push notifications.** Out of scope for the brief.
- **Relative times don't tick.** They are computed against `server_time` at load and refresh on the next pull.
- **Connectivity means "a network interface is up".** A Wi-Fi network with no internet still counts as online. With a real server, the request would simply time out and show the same error state.
- **The mock server's flags aren't saved.** After a restart, the device's saved flags win. A notice read offline on another device is out of scope.
- **Not tested on iOS hardware.** All manual testing was on an Android emulator (API 37). The code has nothing Android-specific apart from the `https` intent query in `AndroidManifest.xml`.
- **No golden (screenshot) tests.**

## With more time

- Golden tests for each state in light, dark, English and Bangla.
- Integration tests (`integration_test`) that drive the rollback and swipe flows on a device.
- A real outbox: queue saves made offline and send them when the connection returns, instead of rolling back at once.
- Tick relative times with a periodic timer, and add pagination for long lists.
- Show the attachment as a file preview (PDF or image) instead of a link.
- A CI workflow running format, analyze and tests on every push.

---

## AI usage

Built with **Claude Code** (Claude Opus 5.5). Every prompt is listed, one by one, in [docs/AI_PROMPTS.md](docs/AI_PROMPTS.md).
