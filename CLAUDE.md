# Winperio

AutoHotkey **v1** utility that tracks window position/size/always-on-top per app and reapplies it on a timer. Main script: `Winperio.ahk`. Supporting classes in `lib/*.ahk` (`class_settings`, `class_window`, `class_log`, `class_utils`, `class_guid`, `class_imagebutton`, `autoxywh`).

Config lives at `%AppData%\Winperio\winperio.ini` (UTF-16). Log at `%AppData%\Winperio\winperio.log`.

## Workflow for changes here

Work in small, reviewable increments:
1. Propose one change (or one tightly-related group of fixes) before editing.
2. Apply it, then tell the user it's ready to test — don't claim success without them testing the real app.
3. Commit only after they confirm it works. One logical change per commit; message explains root cause + fix.
4. Only then move to the next item.

Exception: user may explicitly say to skip testing for a given change ("assuming it works, let's move on") — that's a one-off opt-out, not a standing permission.

**Do not delete pre-existing dead code** found incidentally (unreachable labels, orphaned variables, commented-out blocks) — leave it for manual review, unless the user has explicitly asked to replace/remove that exact thing.

## AutoHotkey v1 gotchas found in this codebase (verify, don't assume)

- **`Gui, <Name>:Default` is required before any ListView/GuiControl call** (`LV_GetText`, `LV_GetNext`, `GuiControlGet`, etc.) inside any label or function that runs as its own thread — a Menu-item handler, hotkey, or timer. Without it, these calls silently return blank with **no error**. This caused a real bug (right-click Delete silently doing nothing).
- **`IniRead` with a literal empty-string default (`% ""`) does not mean "blank"** — it's treated as if no default were given, and returns the literal string `"ERROR"`. Use a single-space default (`% " "`) to get real blank behavior, then `Trim()` if needed.
- **`Gui, Submit` does not capture a `Text` control's displayed value** into its linked variable — only input controls (Edit, Checkbox, ComboBox, etc.) round-trip through Submit. Use `GuiControlGet, Var,, ControlName, Text` instead.
- **`WinSet, AlwaysOnTop` with a blank value toggles** the current state on every call, rather than doing nothing. Always pass an explicit `1`/`0`.
- **The legacy `if var is integer` operator must not be wrapped in parentheses** (`if (var is integer)` silently breaks it via command/expression syntax mixing and gives wrong results) — use plain command syntax: `if var is integer`.
- Deprecated string commands (`StringTrimRight/Left`, `StringRight/Left`, `StringReplace`) have been modernized to `SubStr()`/`StrReplace()` where touched; prefer the modern forms in new code.
- The app self-elevates via UAC on launch (`admin()` calls `Run *RunAs ... /restart`). A background/non-interactive process launch can't click through that prompt and will silently fail to produce a running instance — **to test a change, reload from inside the running app** (Tray menu or File menu → Reload), not by relaunching the script externally.

## Verifying non-obvious AHK v1 behavior

Before relying on uncertain AHK v1 semantics, write an isolated test script and run it with the local AutoHotkey v1 install (e.g. `autohotkeyu64.exe`), writing results to a file (GUI-subsystem scripts have no usable stdout). Confirm empirically before changing the real codebase or asserting behavior as fact — several wrong assumptions this way turned out to be wrong when guessed instead of tested.

## Git

Active branch: `polish-winperio`, periodically merged into `master` with `git merge --no-ff`. Commits end with the standard Claude Code co-author attribution line.

**Bump the patch segment of the version on every committed change.** `Winperio.ahk` has `fileVersion = X.Y.Z` and `;@Ahk2Exe-SetFileVersion X.Y.Z` near the top (keep both in sync) — bump Z only (e.g. 3.0.18 → 3.0.19), not Y. Do it in the same commit as the change.

**Add an entry to `CHANGELOG.md` for every version bump**, in the same commit. User-facing summary only (Added/Fixed/Removed), not every internal detail.
