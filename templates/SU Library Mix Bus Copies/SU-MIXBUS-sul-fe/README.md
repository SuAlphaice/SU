# SU - (Sul!fe) - Mix Bus

Review copy derived from your installed Studio One template **(Sul!fe)**. The installed original template was not changed. This copy is for Studio One 4.6.2 and includes a .song project, .data archive, and .songtemplate descriptor.

## Changes made to this copy

- Added a neutral MIX BUS routed to Main.
- Routed every non-reference channel that previously fed Main through MIX BUS. Existing routes between vocals, instruments, group buses, and nested effect buses remain intact.
- Kept channels whose names identify them as print, reference, or cue paths direct to Main.
- Preserved existing inserts, sends, send enable states, plugin settings, input assignments, faders, pans, tempo, and key.

This makes the final mix bus easy to control while allowing vocal effect returns to bypass a vocal subgroup when their existing routing sends them there. All changes are routing-only; no audio was supplied for listening or level calibration.

## Observed channel organization

| Channel | Type | Route (before → after when changed) | Inserts | Sends |
| --- | --- | --- | --- | --- |
| Input L+R | AudioInput | Created → — |  |  |
| Input L | AudioInput | Created → — | Auto-Key, Auto-Tune Pro |  |
| Input R | AudioInput | Created → — |  |  |
| delay | AudioGroup | Main → MIX BUS | H-Delay Mono, Pro EQ |  |
| 1/2 delay | AudioGroup | Main → MIX BUS | H-Delay Mono 2, Pro EQ |  |
| leadvox | AudioGroup | Main → MIX BUS | Auto-Tune Pro, NS1 Mono, SSLEQ Mono, RVox Mono, CLA-2A Mono |  |
| LayerVox | AudioGroup | Main → MIX BUS | Auto-Tune Pro, NS1 Mono, SSLEQ Mono, RVox Mono, CLA-2A Mono |  |
| BVox | AudioGroup | Main → MIX BUS | Auto-Tune Pro, NS1 Mono, SSLEQ Mono, RVox Mono, CLA-2A Mono |  |
| MIX BUS | AudioGroup | Created → Main |  |  |
| beat | AudioTrack | Main → MIX BUS | Smack Attack Stereo, F6 Stereo, Center Stereo |  |
| Record | AudioTrack | Main → MIX BUS | DeEsser Mono, Pro EQ, NS1 Mono, CLA-2A Mono, SSLEQ Mono |  |
| print  | AudioTrack | Main |  |  |
| vox 1 | AudioTrack | leadvox |  | delay (on) |
| vox 2 | AudioTrack | leadvox |  |  |
| vox 3 | AudioTrack | leadvox |  |  |
| vox 4 | AudioTrack | leadvox |  |  |
| layers 1 | AudioTrack | leadvox |  |  |
| layers 2 | AudioTrack | leadvox |  |  |
| layers 3 | AudioTrack | leadvox |  |  |
| layers 4 | AudioTrack | leadvox |  |  |
| BVox 1 | AudioTrack | leadvox |  | 1/2 delay (on) |
| BVox 2 | AudioTrack | leadvox |  |  |
| BVox 3 | AudioTrack | leadvox |  |  |
| BVox 4 | AudioTrack | leadvox |  |  |
| Vox VCA | AudioVCA | Created → — |  |  |
| Layer | AudioVCA | Created → — |  |  |
| BVoxs | AudioVCA | Created → — |  |  |
| reverb | AudioEffect | Main → MIX BUS | EffectRack, Pro EQ |  |
| W | AudioEffect | Main → MIX BUS | Doubler2 Mono |  |
| rev2 | AudioEffect | Main → MIX BUS | EffectRack 2, Pro EQ |  |

## Main output inserts



## Use notes

Open the .song file directly for a working copy. Before recording or mixing, confirm the device inputs, installed plugins, reference/print routing, and the song's key and tempo. The original installed template remains available in Studio One.