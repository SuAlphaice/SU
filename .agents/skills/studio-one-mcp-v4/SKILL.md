---
name: studio-one-mcp-v4
description: Inspect or adapt the Node-based studio-one-mcp bridge for Windows and Studio One 4.6.2. Use for its offline .song reader, setup paths, or live bridge; distinguish verified behavior from newer-version assumptions.
---

# Studio One MCP: Node Bridge

Use this skill when working with `tools/studio-one-mcp` or the Studio One 4.6.2 compatibility task in `tasks/studio-one-mcp-compatibility/README.md`.

## Known environment and support boundary

- The installed host is Windows with Studio One Professional 4.6.2.58729.
- Node.js 22.14.0 is available. The cloned repository is at commit `96ccd69` on a local shallow clone.
- The upstream README says the bridge was developed against Studio One 5.5.2 on macOS. Windows and newer-version paths are present but untested; Studio One 4 compatibility is not documented.
- Do not describe the live bridge as compatible until the exact Studio One 4.6.2 build has completed the compatibility checks in the task plan.

## Workflow

1. Read the repository README and the specific source being changed. Start with `src/paths.js`, `src/setup/`, `src/bridge.js`, and `device/StudioOneMCP/` when setup or live control is involved.
2. Separate offline `.song` parsing from live control. Success reading a saved song does not prove the in-app JavaScript bridge works.
3. Mark findings as **verified on Studio One 4.6.2**, **documented upstream**, or **unverified**. Do not transfer behavior observed on Studio One 5.5 or 7 to version 4 without evidence.
4. Keep version-specific behavior behind a narrow adapter or capability check. Preserve the existing newer-version path when making a version 4 change.
5. Use a copied, disposable `.song` for compatibility work. Never overwrite the user's original song while diagnosing the parser or bridge.
6. Keep MCP actions read-only until a live test is explicitly scoped. Do not run the setup wizard, install a device into a Studio One profile, register an MCP client, or issue a song-changing command merely because this skill was invoked.
7. Report the Studio One version tested, the operations verified, and any features that remain unsupported.

## Compatibility checkpoints

- Windows profile discovery includes the installed `Studio One 4` profile without selecting a different major version by accident.
- The device's JavaScript SDK calls exist in Studio One 4.6.2 or have a safe fallback. In particular, inspect MIDI wake-up, file I/O, command dispatch, and any use of `deferCommand` or edit-task extensions.
- MIDI port discovery and the setup guide use the Windows loopback configuration described by the project, not macOS IAC assumptions.
- Parser support is evaluated against a copy of a `.song` saved by Studio One 4.6.2.

## Studio One 4.6.2 compatibility work in this checkout

- A local compatibility change in `tools/studio-one-mcp/src/paths.js` uses the operating system's path-list separator. On Windows, use semicolons between multiple `STUDIO_ONE_SONGS`, `STUDIO_ONE_PRESETS`, or `STUDIO_ONE_REMOTE_MAP` paths; drive-letter colons stay intact.
- The Node project profile search pattern includes folders named `Studio One 4`, and its Windows root uses `%APPDATA%`. That is code-level evidence only; do not claim the exact profile or live device works until checked on this machine.
- The installed Studio One 4 built-in devices provide SDK examples. The cloned bridge calls host APIs that still need version-by-version comparison. Do not run its setup wizard or install the device before the API audit and a disposable-song plan.
- The local `codex/studio-one-v4-compat` branch has not been live-tested. Offline `.song` parsing does not prove the in-app bridge works.

### Studio One 4 API evidence found locally

- The installed `devices/PreSonus/ATOM/ATOMComponent.js` calls `Host.GUI.Commands.deferCommand` (lines 298 and 438) and `interpretCommand` (lines 423–424).
- The installed `devices/PreSonus/FaderPort 8+16/FPComponent.js` calls `paramList.addParam` and `connectAliasParam` (lines 126–156, 205–207, and later channel/plug-in bindings).
- These examples confirm those API names occur in scripts shipped with Studio One 4. They do not validate the custom bridge's full behavior, especially `Host.IO` mailbox calls and the edit-task/Music function APIs; those remain open.
