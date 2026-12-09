---
title: Studio One MCP compatibility findings
status: active
tags:
  - studio-one
  - mcp
  - compatibility
---

# Findings so far

Updated 2026-12-09. This is a source audit, not a live compatibility test.

## Studio One 4.6.2

- The Studio One 4 Reference Manual documents adding control surfaces and using Mackie Control. This supports trying the Python project's MCU messages through Studio One's built-in Mackie Control Universal surface. It does not confirm this repository's messages work in 4.6.2. [Reference Manual, Control Surfaces](https://pae-web.presonusmusic.com/downloads/products/pdf/Studio_One_4_Reference_Manual.pdf#page=28)
- Installed Studio One 4 built-in scripts contain examples of `Host.GUI.Commands.deferCommand` and `interpretCommand` in `ATOM/ATOMComponent.js` (lines 298, 423–424, 438), and `paramList.addParam` plus `connectAliasParam` in `FaderPort 8+16/FPComponent.js` (lines 126–156, 205–207, 350+). The custom Node bridge relies on related calls, but these examples do not prove every call or signature it uses is compatible.
- No matching `Host.IO.File`, `Host.IO.openTextFile`, or `Host.IO.createTextFile` examples appeared in the searched built-in `devices/PreSonus` script tree. The Node bridge's mailbox file I/O and custom edit-task APIs therefore remain unverified.

## Node repository

- `src/paths.js` recognizes Windows profile folders named `Studio One *` and searches the `%APPDATA%` PreSonus/Fender roots. This is code-level support; the exact profile selected on this account has not been verified.
- Path-list overrides were split on `:`. That breaks Windows drive-letter paths. The local branch now uses Node's platform-specific `path.delimiter` for `STUDIO_ONE_SONGS`, `STUDIO_ONE_PRESETS`, and `STUDIO_ONE_REMOTE_MAP`.
- Offline song parsing is still unverified against a Studio One 4.6.2 song. A candidate project file exists at `templates/SU Gunnr Vocal Starter/SU Gunnr Vocal Starter.song`; preserve it and make a separate temporary copy before any parser check.
- Do not run the setup wizard or install the custom device until the API audit and a safe rollback plan are complete.

## Python/MIDI repository

- `python-rtmidi` documents that Windows MultiMedia cannot create virtual ports. Its Windows code now looks up an existing output port by exact name and opens it with `open_port`; on macOS/Linux the virtual-port path remains. [python-rtmidi classes](https://spotlightkid.github.io/python-rtmidi/classes.html)
- The Python server exposes only the MCU transport/mixer path as the first Windows candidate. Windows keyboard automation is hidden, macro generation is hidden until its XML is checked, and custom command firing is disabled because the repository marks its MCP Pads surface shelved.
- The target computer currently has no Python launcher installation, and loopMIDI is not confirmed installed. The source changes are therefore not runnable there yet.

## Compatibility boundary

Confirmed: code changes and source-level observations listed above.

Not confirmed: installing either server; reading a `.song` saved by Studio One 4; loading the custom Node device or edit-task extension; or driving Studio One 4 through the MCU bridge. Keep those tasks open in [[TASKS]].
