# SU Baseline Recording and Mix - Waves Favorites

A Studio One 4.6.2 vocal recording and mix starter. It keeps one clean lead path, a separate processed lead path, independent doubles and ad-libs, shared vocal effect returns, and a separate music stem. It uses Waves plugins already present in the saved project, plus Studio One native effects.

## Changes made

- Routed all seven vocal effect returns directly to `MIX BUS`. `BUS VOCALS` controls the dry vocal stem only; the reverb, delays, and parallel-compression return bypass it.
- Added send slots for early reflections, 1/4, 1/8, and 1/2 delays, and parallel compression on the processed lead, doubles, and ad-libs.
- Set every send on those three vocal tracks to bypassed by default. The clean recording track has no inserts or sends.
- Kept the music path separate: the beat and its room/delay returns feed `BUS MUSIC`, which then feeds `MIX BUS`.
- Saved the revised project in Studio One and refreshed the registered Waves Favorites template.

## Signal flow

```text
01 RAW LEAD ─┐
02 LEAD FX ──┼──> BUS VOCALS ──┐
03 DOUBLES ──┤                  ├──> MIX BUS ──> Main
04 AD-LIBS ──┘                  │
Vocal FX sends ─> FX returns ───┘

05 BEAT ───────────> BUS MUSIC ──┐
Music FX returns ────────────────┘
```

The vocal returns join at `MIX BUS` rather than passing through `BUS VOCALS`. Moving the vocal subgroup fader therefore changes the dry vocal stem without also changing the return level. This is a level-control choice; it does not cause phase cancellation. The FX returns do not route back into the source tracks, so the template has no intentional feedback loop.

## Channel layout and saved processing

| Channel | Role | Output | Inserts or sends |
| --- | --- | --- | --- |
| `01 RAW LEAD - RECORD DRY` | Clean source take | `BUS VOCALS` | No inserts or sends |
| `02 LEAD FX - COPY HERE` | Tuned and processed copy | `BUS VOCALS` | Waves Tune Real-Time → Pro EQ → Compressor → DeEsser Mono → CLA Vocals → F6; sends to all seven vocal returns, bypassed |
| `03 DOUBLES - PACKING` | Double tracks and layers | `BUS VOCALS` | Sends to all seven vocal returns, bypassed |
| `04 AD-LIBS - THROWS` | Ad-libs and vocal throws | `BUS VOCALS` | Sends to all seven vocal returns, bypassed |
| `05 BEAT - IMPORT HERE` | Stereo beat | `BUS MUSIC` | Music room and tempo-delay sends, bypassed |
| `R VOX ROOM` | Vocal plate return | `MIX BUS` | Abbey Road Plates |
| `D VOX TEMPO` | General vocal delay return | `MIX BUS` | Beat Delay |
| `R VOX EARLY REFLECTIONS` | Early-reflection depth return | `MIX BUS` | H-Reverb |
| `D VOX 1/4`, `D VOX 1/8`, `D VOX 1/2` | Timing-specific delay returns | `MIX BUS` | Beat Delay on each return |
| `VOX PARALLEL COMP` | Parallel vocal-compression return | `MIX BUS` | CLA-76 |
| `R MUSIC ROOM`, `D MUSIC TEMPO` | Music room and delay returns | `BUS MUSIC` | Room Reverb and Beat Delay |
| `BUS VOCALS`, `BUS MUSIC` | Dry vocal and music stems | `MIX BUS` | Empty |
| `MIX BUS` | Final mix stem | `Main` | Empty |

The lead pitch processor is Waves Tune Real-Time, not Antares Auto-Tune. The chain and FX presets are stored in the `.song` and `.data` archives. Their values are starting points only; they have not been calibrated to a specific singer, microphone, room, or recording.

## Session settings and files

- Studio One Professional 4.6.2.58729
- 44.1 kHz, 24-bit, 4/4, 91 BPM placeholder; set the actual song tempo and key before use.
- [Studio One template descriptor](SU%20Baseline%20Recording%20and%20Mix%20-%20Waves%20Favorites.songtemplate)
- [Template data archive](SU%20Baseline%20Recording%20and%20Mix%20-%20Waves%20Favorites.data)
- [Working song project](SU%20Baseline%20Recording%20and%20Mix%20-%20Waves%20Favorites.song)

## Recording and use

1. Make a new copy of the template. Confirm the interface, microphone input, monitoring path, tempo, and key.
2. Record the clean lead on `01 RAW LEAD - RECORD DRY`. Keep this source without inserts or sends.
3. Copy the take to `02 LEAD FX - COPY HERE` for tuning and processing. Monitor only the intended live path at once to avoid hearing a doubled signal.
4. Record doubles and ad-libs on their own tracks. Enable only the send that serves the part, then set its level while listening with the beat.
5. Keep returns from masking words. If an effect covers the dry vocal, lower its send or automate it before adding more processing.
6. Keep the mix bus free of loudness processing while tracking and balancing. Check the balance quietly, in mono, and against a level-matched reference before export.

## Quality-control notes

- Vocal sources route through `BUS VOCALS`; all seven vocal effect returns route directly to `MIX BUS`; both stem buses feed `MIX BUS`; `MIX BUS` feeds `Main`.
- All vocal send slots on the processed lead, doubles, and ad-libs are bypassed in the saved template. Enable them intentionally.
- Music effects remain on `BUS MUSIC`; they are not mixed into the dry vocal stem.
- The session routing was checked in Studio One. No vocal take or beat was supplied, so no sound-quality or gain-setting claim is made.
