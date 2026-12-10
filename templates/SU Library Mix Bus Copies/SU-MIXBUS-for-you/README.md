# SU - for you - Mix Bus

Review copy derived from your installed Studio One template **for you**. The installed original template was not changed. This copy is for Studio One 4.6.2 and includes a .song project, .data archive, and .songtemplate descriptor.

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
| Input L | AudioInput | Created → — |  |  |
| Input R | AudioInput | Created → — | Auto-Tune Pro, NS1 Mono, FabFilter Pro-DS (Mono) |  |
| reverb  | AudioGroup | Main → MIX BUS | Pro EQ, Room Reverb |  |
| W | AudioGroup | Main → MIX BUS | Doubler2 Stereo |  |
| delay | AudioGroup | Main → MIX BUS | H-Delay Mono, Pro EQ |  |
| 1/2 delay | AudioGroup | Main → MIX BUS | H-Delay Mono 2, Pro EQ |  |
| Voxbus | AudioGroup | Main → MIX BUS | CLA-76 Mono, CLA-2A Mono, Pro EQ, RVox Stereo, C1 comp-gate Stereo, Fresh Air | W (on), 1/2 delay (on) |
| Hook | AudioGroup | Main → MIX BUS | CLA-76 Mono, CLA-2A Mono, RVox Stereo, Pro EQ, C1 comp-gate Stereo, Fresh Air 2 2 | W (on), 1/2 delay (on) |
| layer | AudioGroup | Main → MIX BUS | RVox Stereo | reverb  (on), FX 1 (on), FX 2 (on) |
| vers 2 | AudioGroup | Main → MIX BUS | CLA-76 Mono, CLA-2A Mono, Pro EQ, RVox Stereo, C1 comp-gate Stereo, Fresh Air, EffectRack 2 | W (on), 1/2 delay (on), FX 2 (on) |
| MIX BUS | AudioGroup | Created → Main |  |  |
| beat | AudioTrack | Main → MIX BUS | Smack Attack Stereo, F6 Stereo, Center Stereo |  |
| Record | AudioTrack | layer | DeEsser Mono, Pro EQ | reverb  (on), W (on), FX 2 (off) |
| print  | AudioTrack | Main |  |  |
| vox 1 | AudioTrack | Hook | Auto-Tune Pro 2, DeEsser Mono, Pro EQ, spiff, DeEsser Mono, NS1 Mono, Pro EQ | reverb  (on), W (on), delay (on) |
| vox 2 | AudioTrack | Voxbus |  |  |
| vox 3 | AudioTrack | Voxbus |  |  |
| vox 4 | AudioTrack | Voxbus |  |  |
| layers 1 | AudioTrack | layer |  |  |
| layers 2 | AudioTrack | layer |  |  |
| layers 3 | AudioTrack | layer |  |  |
| layers 4 | AudioTrack | Main → MIX BUS |  |  |
| BVox 1 | AudioTrack | Main → MIX BUS |  | reverb  (on), 1/2 delay (on), W (on) |
| BVox 2 | AudioTrack | Main → MIX BUS |  |  |
| BVox 3 | AudioTrack | Main → MIX BUS |  |  |
| BVox 4 | AudioTrack | Main → MIX BUS |  |  |
| vox 5 | AudioTrack | Voxbus | Auto-Tune Pro 2 2, Pro EQ, spiff, DeEsser Mono, EKramer DR Mono | reverb  (on), W (on), delay (on) |
| vox 6 | AudioTrack | Hook | Auto-Tune Pro 3, DeEsser Mono, Pro EQ, spiff, DeEsser Mono, NS1 Mono, Pro EQ | reverb  (on), W (on), delay (on) |
| vox 7 | AudioTrack | Voxbus | Auto-Tune Pro 2 2 2, Pro EQ, spiff, DeEsser Mono, EKramer DR Mono | reverb  (on), W (on), delay (on) |
| vox 8 | AudioTrack | Hook | Auto-Tune Pro 3 2, Pro EQ, spiff, DeEsser Mono | reverb  (on), W (on), delay (on) |
| vox 9 | AudioTrack | Hook | Auto-Tune Pro 2 3, DeEsser Mono, Pro EQ, spiff, DeEsser Mono, NS1 Mono, Pro EQ | reverb  (on), W (on), delay (on) |
| vox 10 | AudioTrack | Hook | Auto-Tune Pro 2 3 2, DeEsser Mono, Pro EQ, spiff, DeEsser Mono, NS1 Mono, Pro EQ | reverb  (on), W (on), delay (on) |
| vox 11 | AudioTrack | Voxbus | Auto-Tune Pro 2 2 3, Pro EQ, spiff, DeEsser Mono, EKramer DR Mono | reverb  (on), W (on), delay (on) |
| vox 12 | AudioTrack | Voxbus | Auto-Tune Pro 2 2 4, Pro EQ, spiff, DeEsser Mono | reverb  (on), W (on), delay (on), FX 2 (on) |
| vox 13 | AudioTrack | vers 2 |  |  |
| vox 13 | AudioTrack | vers 2 | Auto-Tune Pro 2 2 2 2, Pro EQ, spiff, DeEsser Mono, EKramer DR Mono | reverb  (on), W (on), delay (on) |
| vox 13 | AudioTrack | vers 2 | Auto-Tune Pro 2 2 3 2, Pro EQ, spiff, DeEsser Mono, EKramer DR Mono | reverb  (on), W (on), delay (on) |
| vox 13 | AudioTrack | vers 2 | Auto-Tune Pro 2 2 4 2, Pro EQ, spiff, DeEsser Mono | reverb  (on), W (on), delay (on), FX 2 (on) |
| FX 1 | AudioEffect | Main → MIX BUS | EffectRack |  |
| FX 2 | AudioEffect | Main → MIX BUS | X-Trem |  |

## Main output inserts

Fresh Air 2, C1 comp Stereo, CLA-2A Stereo, L1 limiter Stereo

## Use notes

Open the .song file directly for a working copy. Before recording or mixing, confirm the device inputs, installed plugins, reference/print routing, and the song's key and tempo. The original installed template remains available in Studio One.