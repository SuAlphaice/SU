# SU - Dollo bills - Mix Bus

Review copy derived from your installed Studio One template **Dollo bills**. The installed original template was not changed. This copy is for Studio One 4.6.2 and includes a .song project, .data archive, and .songtemplate descriptor.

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
| Input R | AudioInput | Created → — | NS1 Mono, Scheps 73 Mono |  |
| reverb  | AudioGroup | Main → MIX BUS | H-Reverb Stereo, Pro EQ |  |
| Wside | AudioGroup | Main → MIX BUS | Doubler2 Stereo |  |
| Shortdelay | AudioGroup | Main → MIX BUS | H-Delay Mono, Pro EQ |  |
| 1/2 delay | AudioGroup | Main → MIX BUS | H-Delay Mono 2, Pro EQ |  |
| X-T | AudioGroup | Main → MIX BUS | X-Trem |  |
| VOX BUS | AudioGroup | Main → MIX BUS | Scheps 73 Stereo, CLA Vocals Stereo, FabFilter Pro-Q 3, F6 Mono, RVox Stereo, CLA-76 Stereo, CLA-2A Stereo | J37 (off), Mv Delay (on), WMain (on), MR (on), Png-png bgv (on) |
| BEAT | AudioGroup | Main → MIX BUS | L1 limiter Stereo |  |
| Layer | AudioGroup | Main → MIX BUS | DeEsser Mono, SSLEQ Stereo, C1 comp-gate Stereo, Pro EQ | 1/4 bgv (on) |
| BVox | AudioGroup | Main → MIX BUS | RVox Stereo | BGVD (on) |
| Mv Delay | AudioGroup | Main → MIX BUS |  | 1/4 delay (on), 1/16 delay (off), 1/8 delay (off), 1/2 delay (on) |
| BGVD | AudioGroup | Main → MIX BUS |  | 1/2 bgv (on), 1/4 bgv (on), 1/8 bgv (on), 1/16 bgv (on), Png-png bgv (on) |
| MR | AudioGroup | Main → MIX BUS |  | reverb  (on), RMSmall (on), RMM (on), RM3 (on) |
| BGVR | AudioGroup | Main → MIX BUS |  | bgvPlate (on), Reveb bgv (on) |
| All Delay | AudioGroup | Main → MIX BUS |  | Reveb bgv (on), bgvPlate (on) |
| MIX BUS | AudioGroup | Created → Main |  |  |
| beat | AudioTrack | BEAT | Smack Attack Stereo, F6 Stereo, Center Stereo |  |
| Record | AudioTrack | Main → MIX BUS | Scheps 73 Stereo, DeEsser Mono, C6-SideChain Stereo, CLA Vocals Stereo | FX 1 (on) |
| print  | AudioTrack | Main |  |  |
| vox 1 | AudioTrack | VOX BUS | DeEsser Mono, C6-SideChain Stereo, CLA-2A Mono | FX 1 (on), Wside (on) |
| vox 2 | AudioTrack | VOX BUS | DeEsser Mono, C6-SideChain Stereo, CLA-2A Mono | FX 1 (on), Wside (on) |
| vox 3 | AudioTrack | VOX BUS | DeEsser Mono | FX 1 (on) |
| vox 4 | AudioTrack | VOX BUS | DeEsser Mono | FX 1 (on) |
| layers 1 | AudioTrack | Layer | Auto-Tune Pro 6 |  |
| layers 2 | AudioTrack | Layer | Auto-Tune Pro 7 |  |
| layers 3 | AudioTrack | Layer |  |  |
| layers 4 | AudioTrack | Layer |  |  |
| BVox 1 | AudioTrack | BVox | DeEsser Mono |  |
| BVox 2 | AudioTrack | BVox | DeEsser Mono |  |
| BVox 3 | AudioTrack | BVox | DeEsser Mono |  |
| BVox 4 | AudioTrack | BVox | DeEsser Mono |  |
| vox 5 | AudioTrack | VOX BUS | Pro EQ, DeEsser Mono, Pro EQ | FX 1 (on), bgvPlate (on), Reveb bgv (on), 1/4 bgv (on) |
| Record(30) | AudioTrack | BVox | DeEsser Mono |  |
| Record 2 | AudioTrack | VOX BUS | Scheps 73 Stereo, DeEsser Mono, C6-SideChain Stereo, CLA-2A Mono | FX 1 (on), Flanger (on), J37 (on) |
| Record 3 | AudioTrack | VOX BUS | Scheps 73 Stereo, DeEsser Mono, C6-SideChain Stereo, CLA-2A Mono | FX 1 (on), Flanger (on), J37 (on) |
| Record 4 | AudioTrack | Main → MIX BUS | Scheps 73 Stereo, DeEsser Mono, C6-SideChain Stereo, CLA Vocals Stereo | FX 1 (on) |
| Shaperbox | AudioEffect | Main → MIX BUS | ShaperBox 3 |  |
| Flanger | AudioEffect | Main → MIX BUS | MetaFlanger Stereo |  |
| all in one | AudioEffect | Main → MIX BUS | Butch Vig Vocals Mono |  |
| J37 | AudioEffect | Main → MIX BUS | J37 Stereo |  |
| RMSmall | AudioEffect | Main → MIX BUS | MannyM Reverb Stereo, Pro EQ |  |
| sterowid | AudioEffect | Main → MIX BUS | B360 5.1/Quad, Pro EQ |  |
| PLComp | AudioEffect | Main → MIX BUS | SSLComp Mono |  |
| S1wid | AudioEffect | Main → MIX BUS | S1 Imager Stereo |  |
| WMain | AudioEffect | Main → MIX BUS | Doubler2 Stereo |  |
| 1/4 delay | AudioEffect | All Delay | H-Delay Mono 2 2 |  |
| 1/16 delay | AudioEffect | All Delay | H-Delay Mono 2 3 |  |
| 1/8 delay | AudioEffect | All Delay | H-Delay Mono 2 4 |  |
| 1/2 bgv | AudioEffect | All Delay | H-Delay Mono 2 5 |  |
| 1/4 bgv | AudioEffect | All Delay | H-Delay Mono 2 6 |  |
| 1/8 bgv | AudioEffect | All Delay | H-Delay Mono 2 7 |  |
| 1/16 bgv | AudioEffect | All Delay | H-Delay Mono 2 8 |  |
| bgvPlate | AudioEffect | Main → MIX BUS | Abbey Road Plates Stereo, Pro EQ |  |
| Reveb bgv | AudioEffect | Main → MIX BUS | FabFilter Pro-R, Pro EQ |  |
| Png-png bgv | AudioEffect | Main → MIX BUS | EffectRack |  |
| RMM | AudioEffect | Main → MIX BUS | RVerb Stereo |  |
| RM3 | AudioEffect | Main → MIX BUS | IRLive Stereo |  |
| FX 1 | AudioEffect | Main → MIX BUS | Auto-Tune Pro |  |
| h3000 | AudioEffect | Main → MIX BUS | H3000 Factory Mk II |  |

## Main output inserts

Lofi Space Stereo, Pro EQ, SSLComp Mono, L1 limiter Stereo

## Use notes

Open the .song file directly for a working copy. Before recording or mixing, confirm the device inputs, installed plugins, reference/print routing, and the song's key and tempo. The original installed template remains available in Studio One.