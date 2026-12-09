---
name: studio-one-midi-mcp-v4
description: Inspect or adapt the Python/MIDI StudioOneMcp project for Windows and Studio One 4.6.2. Use when working with its MIDI command bridge, control-surface device, or platform-specific setup.
---

# Studio One MCP: MIDI Command Bridge

Use this skill when working with `tools/StudioOneMcp` or the Studio One 4.6.2 compatibility task in `tasks/studio-one-mcp-compatibility/README.md`.

## Known environment and support boundary

- The installed host is Windows with Studio One Professional 4.6.2.58729.
- The Python launcher reports that Python is not installed. Do not assume Python, a virtual MIDI port, or loopMIDI is available.
- The cloned repository is at commit `6b76d0f` on a local shallow clone. Its README focuses on Studio One 7 on macOS; it mentions loopMIDI as a Windows/Linux loopback, while its current CoreMIDI implementation is macOS-only.
- Treat the Studio One 4 control-surface API and the Windows path as unverified until checked against the installed host.

## Workflow

1. Read the repository README, `SETUP.md`, and the relevant platform code before proposing a setup path. Start with `src/studio_one_mcp/commands.py`, `coremidi.py`, `midi_bridge.py`, and `studio-one-devices/StudioOneMCPPads/`.
2. Keep the MIDI command transport, MCU surface, macOS menu automation, and macro-file generation as separate capabilities. A working Windows MIDI port does not prove the Studio One 4 device can receive or dispatch commands.
3. Use a Windows MIDI backend for Windows. Do not import or call CoreMIDI APIs on Windows; isolate platform-specific behavior and keep macOS behavior intact.
4. Verify that Studio One 4.6.2 exposes each control-surface API used by the device before treating that feature as supported.
5. Keep command execution read-only during initial connection checks. Use a disposable song for any later edit test, and clearly identify commands that change the session.
6. Use a project-local Python environment if Python is installed for the work. Do not install global packages, loopMIDI, or register an MCP client as an automatic side effect of invoking this skill.
7. Report the host version, platform, MIDI transport, commands verified, and known limits.

## Compatibility checkpoints

- Windows Python support works without loading `coremidi.py`.
- The control surface device loads in Studio One 4.6.2 and receives a harmless test command over a loopback port.
- Version-specific command names and surface bindings are checked in Studio One 4.6.2 rather than assumed from Studio One 7.
- Setup instructions distinguish prerequisites from already-installed components and include a clear uninstall or rollback path.

## Studio One 4.6.2 Windows compatibility work in this checkout

- `tools/StudioOneMcp/src/studio_one_mcp/midi_ports.py` now opens an existing Windows MIDI output only when its name exactly matches the configured port. Create a loopMIDI port named `StudioOneMCP` before running the local server; the server can list outputs with `studio-one-mcp --list-ports`.
- On non-Windows systems, the prior virtual-port path remains. CoreMIDI unique-ID pinning runs only on macOS.
- On Windows, keyboard automation and generated macros are hidden because their Studio One 4 behavior is unverified. The command list is informational, and `studio_one_run_command` is disabled because the custom MCP Pads surface is shelved.
- The user's machine currently has no Python launcher installation. Do not claim this MCP project is ready to run until Python and loopMIDI prerequisites are deliberately handled.
- The local `codex/studio-one-v4-compat` branch has not been tested live with Studio One 4.6.2. Verify MCU transport and mixer behavior only later, in a disposable song.
