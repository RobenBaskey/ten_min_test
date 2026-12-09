# AI usage log

Tool: **Claude Code** (model: Claude Opus 5.5), in VS Code, working in this repository.

Below is every prompt I gave, in order, word for word. The AI wrote code, ran `flutter analyze` and the tests, and checked the app on an Android emulator through `adb` screenshots. I reviewed each step and made every commit myself.

---

### 1. Read the brief

> Check this file first
>
> *(attached: `Assessment Brief.pdf`, the Notice 101 brief with wireframes and mock data)*

The AI summarised the brief and listed gaps in it:
- 5 notices given but 12 asked for.
- Times of day only, but the wireframes show "2 h ago".
- A 5 s vs 0.5 s delay conflict.
- "Turn off the internet" with a local mock.
- Garbled Bangla text.

It proposed a default for each.

### 2. Plan only

> go ahead, include the bonus features too
>
> don't implement code yet

The AI wrote the full plan: packages, folders, mock API, controller logic, UI, tests and the commit steps. It flagged two choices that go beyond the brief: an extra `POST /notices/{id}/unread` endpoint, and filtering unread notices on the device.

### 3. Start, with commits left to me

> don't commit yourself, after complete 1 step then tell me I will commit
>
> start building

**Step 1:** project setup, packages, theme, localisation.

### 4.

> committed, start step 2

**Step 2:** domain models, mock Dio API, repository, local read cache, data-layer tests.

### 5.

> committed, start step 3

**Step 3:** the list screen, filters, badge, loading / empty / error states, pull to refresh. Checking on the emulator found two bugs, both fixed:
- Riverpod 3 keeps old data in loading and error states, which hid the error screen.
- `.tr()` didn't update on a live language switch.

### 6.

> committed, start step 4

**Step 4:** optimistic mark read and mark all read, rollback with Retry, the double-tap guard.

### 7.

> committed, start step 5

**Step 5 (bonus):** category chips, swipe to mark read / unread with Undo, attachment chip.

### 8.

> committed, start step 6

**Step 6:** controller and widget tests. These found and fixed a wireframe mismatch: "Mark all read" was showing on the empty screen.

### 9.

> committed, start step 7

**Step 7:** this log and the README.
