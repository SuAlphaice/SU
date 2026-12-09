---
title: Studio One MCP compatibility tasks
status: active
tags:
  - studio-one
  - mcp
  - tasks
---

# Task checklist

## Easy part and baseline

- [x] Record the Studio One, Windows, Node, Python, and repository revision baseline.
- [x] Shallow-clone both public MCP repositories under `tools/`.
- [x] Create a local `codex/studio-one-v4-compat` branch in each clone.
- [x] Create two project-local Codex skills for these MCP repositories.
- [x] Open this task folder as a vault in the installed Obsidian app.

## Compatibility audit

- [x] Find the Studio One 4 manual's Mackie Control setup and inspect installed S1 4 built-in device scripts for SDK examples.
- [x] Confirm local Studio One 4 scripts use `paramList.addParam`, `connectAliasParam`, `interpretCommand`, and `deferCommand`.
- [ ] Confirm the custom bridge's `Host.IO` file calls and edit-task/Music function APIs on Studio One 4.6.2.
- [x] Audit Node bridge profile discovery patterns and Windows setup paths; exact profile selection on this account remains unverified.
- [ ] Audit Node bridge JavaScript calls against Studio One 4.6.2, especially MIDI wake-up, file I/O, command dispatch, edit-task extensions, and deferred commands.
- [ ] Audit offline `.song` parsing using a copy of a Studio One 4.6.2 song.
- [x] Record the existing SU template song as a candidate input for a disposable parser copy; the original remains untouched.
- [x] Audit Python/MIDI platform separation and add exact-name Windows loopMIDI port opening; live Studio One binding remains unverified.
- [x] Choose the first feature subset: MCU transport/mixer controls, with command firing disabled until its shelved surface is fixed.

## Implementation

- [x] Create a `codex/` compatibility branch in each cloned repository before editing.
- [x] Fix Node Windows environment path-list splitting; profile discovery already matches `Studio One 4` names by code inspection.
- [ ] Add version-gated host API adapters or fallbacks for the Node bridge where evidence supports them.
- [x] Add a Windows MIDI backend for the Python project without changing its macOS virtual-port path.
- [x] Hide unsupported Windows keyboard automation and unverified Windows macro generation; disable the shelved command-CC tool.
- [x] Document Windows MIDI prerequisites and unsupported features; rollback steps remain to be written before device installation.

## Verification and closeout

- [ ] Verify offline reading against a disposable Studio One 4.6.2 `.song` copy.
- [ ] Verify the bridge loads in a disposable Studio One 4.6.2 session.
- [ ] Verify read-only status and track-list operations before trying any session edits.
- [ ] Record any live test result, failure, and fix in this vault.
- [x] Update both Codex skills with the current compatibility boundary; live verification remains open.
- [x] Summarize current changes and remaining work in this vault; keep all changes local unless asked to publish.
