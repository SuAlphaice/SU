# SU - pop Rock - Mix Bus

Review copy derived from your installed Studio One template **pop Rock**. The installed original template was not changed. This copy is for Studio One 4.6.2 and includes a .song project, .data archive, and .songtemplate descriptor.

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
| Input R | AudioInput | Created → — | Auto-Tune Pro, NS1 Mono, Scheps 73 Mono, MannyM Distortion Mono |  |
| reverb  | AudioGroup | Main → MIX BUS | H-Reverb Stereo, Pro EQ, CLA-2A Stereo |  |
| W | AudioGroup | Main → MIX BUS | Doubler2 Stereo, CLA-2A Stereo |  |
| delay | AudioGroup | Main → MIX BUS | H-Delay Mono, Pro EQ, CLA-2A Stereo |  |
| 1/2 delay | AudioGroup | Main → MIX BUS | H-Delay Mono 2, Pro EQ |  |
| X-T | AudioGroup | Main → MIX BUS | X-Trem |  |
| VOX BUS | AudioGroup | Main → MIX BUS | DeEsser Mono, API-550A Stereo, CLA-2A Stereo, CLA-76 Stereo, C6-SideChain Stereo, L1 limiter Stereo | FX 3 (off) |
| BEAT | AudioGroup | Main → MIX BUS | L1 limiter Stereo |  |
| MIX BUS | AudioGroup | Created → Main |  |  |
| beat | AudioTrack | BEAT | Smack Attack Stereo, F6 Stereo, Center Stereo |  |
| Record | AudioTrack | Main → MIX BUS | Pro EQ, DeEsser Mono, CLA-2A Mono, ShaperBox 3 2, MannyM Distortion Mono | reverb  (on), W (off), FX 5 (on), delay (on), FX 2 (on) |
| print  | AudioTrack | Main |  |  |
| vox 1 | AudioTrack | VOX BUS | Pro EQ, Auto-Tune Pro 2, Pro EQ, DeEsser Mono | reverb  (on), W (on), delay (on), FX 2 (on) |
| vox 2 | AudioTrack | VOX BUS | Auto-Tune Pro 3, Pro EQ, DeEsser Mono | reverb  (on) |
| vox 3 | AudioTrack | VOX BUS | Auto-Tune Pro 4, Pro EQ | reverb  (on) |
| vox 4 | AudioTrack | VOX BUS | Auto-Tune Pro 5, Pro EQ | reverb  (on) |
| layers 1 | AudioTrack | Main → MIX BUS |  |  |
| layers 2 | AudioTrack | Main → MIX BUS |  |  |
| layers 3 | AudioTrack | Main → MIX BUS |  |  |
| layers 4 | AudioTrack | Main → MIX BUS |  |  |
| BVox 1 | AudioTrack | Main → MIX BUS |  | reverb  (on), 1/2 delay (on), W (on) |
| BVox 2 | AudioTrack | Main → MIX BUS |  |  |
| BVox 3 | AudioTrack | Main → MIX BUS |  |  |
| BVox 4 | AudioTrack | Main → MIX BUS |  |  |
| FX 1 | AudioEffect | Main → MIX BUS | ShaperBox 3 |  |
| FX 2 | AudioEffect | Main → MIX BUS | MetaFlanger Stereo |  |
| FX 3 | AudioEffect | Main → MIX BUS | Butch Vig Vocals Mono |  |
| FX 4 | AudioEffect | Main → MIX BUS | J37 Stereo |  |
| FX 5 | AudioEffect | Main → MIX BUS | MannyM Reverb Stereo, CLA-2A Stereo |  |

## Main output inserts

L1 limiter Stereo

## Use notes

Open the .song file directly for a working copy. Before recording or mixing, confirm the device inputs, installed plugins, reference/print routing, and the song's key and tempo. The original installed template remains available in Studio One.