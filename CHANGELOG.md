# Changelog

All notable changes to this project are documented here. Format loosely follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [3.0.20] - 2026-12-07

### Added
- Manually adjusting an X/Y/W/H field in the Add/Edit dialog now live-moves/resizes the real target window as you type.

## [3.0.19] - 2026-12-07

### Fixed
- Clearing an X/Y/W/H coordinate field now leaves that axis unchanged instead of silently saving it as `0` and applying it as a real coordinate.

## [3.0.18] - 2026-12-07

### Added
- Working Delete option in the window list's right-click context menu.
- A real Button control for Add, replacing the image-hover hack.
- Always-on-top checkbox is now fully wired up end-to-end.

### Fixed
- Missing `#Include` for `class_guid.ahk` and `autoxywh.ahk` (was crashing on window resize).
- Title/Class/Process identifiers now persist and restore correctly per entry.
- Blank Title/Class/Process values default to blank instead of the literal string `ERROR`; their checkbox unchecks itself when the value is blank.
- Saving now overwrites an existing matching entry instead of creating a duplicate.
- `Log.Write` now actually writes to the log file instead of silently doing nothing.
- A race condition that could apply Always-on-top to the wrong window has been fixed.
- GUID-based sequence IDs replaced with simple sequential integers.
- "Run on startup" no longer requires two clicks to disable.
- The Add/Edit dialog no longer misdetects itself as the target window.
- Wrong property name in a dead `SaveCoords` label.

### Removed
- `Directory.Build.targets` (unused).
