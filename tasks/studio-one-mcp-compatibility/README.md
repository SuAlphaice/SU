---
title: Studio One MCP compatibility
status: active
tags:
  - studio-one
  - mcp
  - compatibility
---

# Studio One MCP compatibility for 4.6.2

Make the two cloned MCP projects useful with the installed Windows copy of Studio One Professional 4.6.2.58729. Keep verified support separate from assumptions; if full live control is not feasible, define and deliver the safest useful subset.

## Current baseline

| Item | Observed state |
|---|---|
| Operating system | Windows |
| Studio One | Professional 4.6.2.58729 |
| Node.js | 22.14.0; meets the Node repository's stated Node 20+ requirement |
| Python | Not installed according to the Python launcher |
| Node MCP repository | `tools/studio-one-mcp`, commit `96ccd69`; upstream tested on Studio One 5.5.2/macOS, Windows paths present but untested |
| Python/MIDI MCP repository | `tools/StudioOneMcp`, commit `6b76d0f`; docs focus on Studio One 7/macOS and mention loopMIDI for Windows/Linux |
| Obsidian | Installed; task folder is open as a separate `studio-one-mcp-compatibility` vault alongside `KB` |

The MCP projects are cloned source only. Neither is installed or registered with an MCP client. Compatibility with Studio One 4.6.2 has not been established.

## Easy part completed

- Two project-local Codex skills are saved under `.agents/skills/`.
- Both shallow clones are on local `codex/studio-one-v4-compat` branches.
- The task folder is open as its own Obsidian vault, `studio-one-mcp-compatibility`, alongside the existing `KB` vault.
- The Python/MIDI clone now opens an existing exact-name loopMIDI output on Windows, skips CoreMIDI outside macOS, hides Windows keyboard automation and unverified macro generation, and refuses to send the shelved command-surface CCs.
- The Node clone now parses environment path lists with the operating system's path separator, so Windows drive-letter paths are not split at `:`.

## Plan

Reviewable patch files for both local source changes are stored under [patches](patches/README.md) so they can be reapplied to the pinned upstream revisions.

1. **Audit compatibility:** inspect both repositories' host API calls, Windows setup paths, saved-song assumptions, and platform-specific MIDI code. Check available Studio One 4.6 documentation or SDK evidence.
2. **Choose a safe first feature:** target Python/MIDI MCU transport and mixer controls over loopMIDI. Port listing is the read-only connection check; live behavior is still unverified.
3. **Implement version-specific support:** the Python Windows MIDI path and Node Windows path-list fix are in the local branches. Keep the Node in-app JavaScript bridge, song parser, macro writer, and remaining Studio One 4 assumptions unclaimed until tested.
4. **Set up without disturbing the system:** record the Python and loopMIDI prerequisites, use a disposable song, and add rollback instructions before any device installation.
5. **Verify on Studio One 4.6.2:** begin with a copied `.song`, then a disposable session. Verify connection and read-only calls before testing any command that changes a session.
6. **Update the skills and docs:** record the exact build, verified operations, setup steps, and remaining limits.

## Findings

See [[FINDINGS]] for the evidence gathered so far, including which Studio One 4 APIs were found in the installed built-in scripts and which still need direct verification.

## Guardrails

- Do not run an upstream setup script or register either MCP server without an explicit install request.
- Do not test against an original user song. Make a disposable copy first.
- Do not claim live compatibility from successful offline parsing or from code paths that merely mention Windows.
- Studio One 4's reference manual documents the Mackie Control surface path, and the installed S1 4 device scripts provide examples of the local scripting SDK. These sources do not prove this repo's custom bridge works. [Studio One 4 Reference Manual](https://pae-web.presonusmusic.com/downloads/products/pdf/Studio_One_4_Reference_Manual.pdf#page=28)
- Python MIDI library docs say Windows MultiMedia does not support creating virtual ports; the Windows path therefore opens an existing loopMIDI endpoint by exact name. [python-rtmidi classes](https://spotlightkid.github.io/python-rtmidi/classes.html)
- The owner explicitly authorized publishing the SU research, skills, and template materials to the public SU repository. Keep the upstream MCP repositories' local source edits separate; use the patch files in this task folder to review or reapply those changes.

## Navigation

- [[TASKS]]
- [[FINDINGS]]
- [Node bridge upstream README](https://github.com/NeanderthalMan/studio-one-mcp)
- [Python/MIDI bridge upstream README](https://github.com/tiwadara/StudioOneMcp)
- [Local checkout and patch instructions](../../tools/README.md)
