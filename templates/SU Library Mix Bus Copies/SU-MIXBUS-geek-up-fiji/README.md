# SU - Geek up fiji - Mix Bus

Review copy derived from your installed Studio One template **Geek up fiji**. The installed original template was not changed. This copy is for Studio One 4.6.2 and includes a .song project, .data archive, and .songtemplate descriptor.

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
| Input R | AudioInput | Created → — | Auto-Tune Pro, NS1 Mono, Scheps 73 Mono |  |
| reverb  | AudioGroup | Main → MIX BUS | H-Reverb Stereo, Pro EQ, CLA-2A Stereo |  |
| W | AudioGroup | Main → MIX BUS | Doubler2 Stereo, CLA-2A Stereo |  |
| delay | AudioGroup | Main → MIX BUS | H-Delay Mono, Pro EQ, CLA-2A Stereo |  |
| 1/2 delay | AudioGroup | Main → MIX BUS | H-Delay Mono 2, Pro EQ |  |
| X-T | AudioGroup | Main → MIX BUS | X-Trem |  |
| VOX BUS | AudioGroup | Main → MIX BUS | Scheps 73 Stereo, DeEsser Mono, C6-SideChain Stereo, CLA-76 Stereo, CLA-2A Stereo, CLA Vocals Stereo, soothe2, Fresh Air, RVox Stereo, REQ 4 Stereo, CLA Vocals Stereo | FX 4 (on) |
| BEAT | AudioGroup | Main → MIX BUS | L1 limiter Stereo |  |
| Bus 1 | AudioGroup | Main → MIX BUS | RVox Stereo, SSLEQ Stereo, DeEsser Mono, C1 comp-gate Stereo, Pro EQ |  |
| BCVox | AudioGroup | Main → MIX BUS | RVox Stereo |  |
| MIX BUS | AudioGroup | Created → Main |  |  |
| beat | AudioTrack | BEAT | Smack Attack Stereo, F6 Stereo, Center Stereo |  |
| Record | AudioTrack | Main → MIX BUS | Scheps 73 Stereo, DeEsser Mono, C6-SideChain Stereo, CLA-2A Stereo, CLA Vocals Stereo, soothe2, Fresh Air 2, REQ 4 Stereo, CLA Vocals Stereo | reverb  (off), W (off), FX 5 (on), delay (on), FX 2 (on) |
| print  | AudioTrack | Main |  |  |
| vox 1 | AudioTrack | VOX BUS | Auto-Tune Pro, Pro EQ, DeEsser Mono, Pro EQ | reverb  (off), W (off), delay (off), FX 2 (off) |
| vox 2 | AudioTrack | VOX BUS | Auto-Tune Pro, Pro EQ, DeEsser Mono, Pro EQ | reverb  (off) |
| vox 3 | AudioTrack | VOX BUS | Auto-Tune Pro, Pro EQ | reverb  (off), FX 4 (off) |
| vox 4 | AudioTrack | VOX BUS | Auto-Tune Pro, Pro EQ, DeEsser Mono, Pro EQ | reverb  (off) |
| layers 1 | AudioTrack | Bus 1 | Auto-Tune Pro 6, Pro EQ | FX 5 (on) |
| layers 2 | AudioTrack | Bus 1 | Auto-Tune Pro 7, Pro EQ | FX 5 (on) |
| layers 3 | AudioTrack | Bus 1 |  | FX 5 (on) |
| layers 4 | AudioTrack | Bus 1 |  |  |
| BVox 1 | AudioTrack | BCVox |  | reverb  (on), 1/2 delay (on), W (on) |
| BVox 2 | AudioTrack | BCVox |  | reverb  (on), 1/2 delay (on) |
| BVox 3 | AudioTrack | BCVox |  |  |
| BVox 4 | AudioTrack | BCVox |  |  |
| vox 5 | AudioTrack | VOX BUS | Auto-Tune Pro 2 2, Pro EQ, DeEsser Mono, Pro EQ | reverb  (on) |
| Record(30) | AudioTrack | BCVox |  |  |
| vox 6 | AudioTrack | VOX BUS | Auto-Tune Pro 2, Pro EQ | reverb  (on), FX 4 (on) |
| vox 6 | AudioTrack | VOX BUS | Auto-Tune Pro 3, Pro EQ, DeEsser Mono, Pro EQ | reverb  (on), W (on), delay (on), FX 2 (off) |
| vox 6 | AudioTrack | VOX BUS | Auto-Tune Pro 4, Pro EQ | reverb  (off), W (off), delay (off) |
| vox 6 | AudioTrack | VOX BUS | Auto-Tune Pro 5, Pro EQ, DeEsser Mono, Pro EQ | reverb  (off), W (off) |
| Record 2 | AudioTrack | Main → MIX BUS | Auto-Tune Pro, Scheps 73 Stereo, DeEsser Mono, C6-SideChain Stereo, CLA-2A Stereo, CLA Vocals Stereo, soothe2, Fresh Air 2 2, REQ 4 Stereo, CLA Vocals Stereo | reverb  (off), W (off), FX 5 (off), delay (off), FX 2 (off) |
| FX 1 | AudioEffect | Main → MIX BUS | ShaperBox 3 |  |
| FX 2 | AudioEffect | Main → MIX BUS | MetaFlanger Stereo |  |
| FX 3 | AudioEffect | Main → MIX BUS | Butch Vig Vocals Mono |  |
| FX 4 | AudioEffect | Main → MIX BUS | J37 Stereo |  |
| FX 5 | AudioEffect | Main → MIX BUS | MannyM Reverb Stereo, CLA-2A Stereo |  |
| FX 6 | AudioEffect | Main → MIX BUS | B360 5.1/Quad |  |
| FX 7 | AudioEffect | Main → MIX BUS | SSLComp Mono |  |

## Main output inserts

Lofi Space Stereo, Pro EQ, SSLComp Mono, L1 limiter Stereo

## Use notes

Open the .song file directly for a working copy. Before recording or mixing, confirm the device inputs, installed plugins, reference/print routing, and the song's key and tempo. The original installed template remains available in Studio One.