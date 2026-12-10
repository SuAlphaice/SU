# SU Baseline Recording and Mix

This is the general starting blueprint that combines the repeated session, recording, gain, balance, and effects ideas in the saved theory notes. It is a practical default for Studio One Professional 4.6.2, not a universal mix recipe and not a claim about one engineer's exact settings.

## Changes made

- Vocal room and delay returns now feed `MIX BUS` directly, bypassing the dry `BUS VOCALS` subgroup.
- `BUS VOCALS` remains the fader for the dry vocal stem; `BUS MUSIC` controls the beat and music returns; both feed `MIX BUS`.
- Updated the offline builder, validator expectations, signal-flow notes, and routing checklist to match the direct vocal-return path.

## Files

- [Studio One template descriptor](SU%20Baseline%20Recording%20and%20Mix.songtemplate) for the New Song template browser
- [Template data archive](SU%20Baseline%20Recording%20and%20Mix.data), the format referenced by the descriptor
- [Song archive](SU%20Baseline%20Recording%20and%20Mix.song), for opening as a normal song project
- [Rebuild script](../../tools/build_baseline_studio_one_template.ps1) and [offline QC script](../../tools/validate_baseline_studio_one_template.ps1)
- [Complete theory index](../../theory/README.md)

The session is 44.1 kHz, 24-bit, 4/4, and 91 BPM as a placeholder. Set the actual tempo and key for the song. No source audio or takes are included. Confirm the microphone input and audio interface before recording.

## Plugin requirements

The template uses Studio One native effects already confirmed in the local starter or Studio One 4 factory templates: Pro EQ, Compressor, DeEsser Mono, Room Reverb, and Beat Delay. See the [Studio One plugin inventory](../../plugins/studio-one-inventory.md). The lead chain is an uncalibrated starting path; tune and adjust it by listening. The four return effects are shared sends, and all sends start bypassed.

## Tracks and routing

| Channel | Purpose | Routes to | Inserts and sends |
| --- | --- | --- | --- |
| 01 RAW LEAD - RECORD DRY | Capture the clean lead and preserve the source | BUS VOCALS | No inserts or sends |
| 02 LEAD FX - COPY HERE | Copy the lead here for tuning and processing | BUS VOCALS | Pro EQ → Compressor → DeEsser Mono; room and tempo-delay sends off |
| 03 DOUBLES - PACKING | Record or copy doubles separately | BUS VOCALS | Room and tempo-delay sends off |
| 04 AD-LIBS - THROWS | Keep ad-libs and throws separate | BUS VOCALS | Room and tempo-delay sends off |
| 05 BEAT - IMPORT HERE | Import the stereo instrumental | BUS MUSIC | Music room and tempo-delay sends off |
| R VOX ROOM | Shared room space for vocal layers | MIX BUS | Room Reverb, wet return |
| D VOX TEMPO | Shared tempo-synced delay for vocal layers | MIX BUS | Beat Delay, wet return |
| R MUSIC ROOM | Shared room space for music elements | BUS MUSIC | Room Reverb, wet return |
| D MUSIC TEMPO | Shared tempo-synced delay for music elements | BUS MUSIC | Beat Delay, wet return |
| BUS VOCALS | Controls dry vocal layers as one stem | MIX BUS | Empty |
| BUS MUSIC | Controls beat and its effect returns as one stem | MIX BUS | Empty |
| MIX BUS | Sum of the vocal and music stems | Main | Empty |

Signal flow:

Raw lead, Lead FX, Doubles, and Ad-libs -> BUS VOCALS -> MIX BUS -> Main.
Vocal room and delay returns -> MIX BUS, bypassing BUS VOCALS.
Beat -> BUS MUSIC -> MIX BUS -> Main.
Music room and delay returns -> BUS MUSIC.

FX sends are created but bypassed. Enable a send only when it helps the part, then set its level while listening in context. Vocal FX returns go directly to MIX BUS, so BUS VOCALS controls the dry vocal stem while the effect returns are balanced independently. Music returns stay on BUS MUSIC. The returns are wet so the send amount controls the effect balance. Keep the raw recording track dry. If monitoring through a processed path, monitor only one vocal path at a time to avoid hearing a doubled live signal.

## Use procedure

1. Save a copy for the song. Set its tempo and key, confirm audio-device inputs, and import the beat.
2. Organize tracks by role and check the input before recording. Record the lead clean on track 01.
3. Keep the clean take unchanged. Copy it to track 02 for tuning and processing; use doubles and ad-libs on their separate tracks.
4. Start with fader balance and panning. Set the important element hierarchy before adding corrective processing.
5. Use EQ, filters, compression, gates, and saturation only to solve a heard problem or achieve a stated goal. Match output level when comparing processing.
6. Turn on shared sends selectively. Keep repeats and reverberation from masking words or the beat. Duck an effect only if it is covering the source and automation or send changes do not solve it.
7. Keep the mix bus empty while recording and balancing. Do not treat a limiter or loudness chain as a required recording step.
8. Put a reference on a temporary track routed straight to Main, outside MIX BUS. Level-match it for comparison, then mute or remove it before export. Check at a quiet monitor level and in mono/translation; recheck the mix after each meaningful change.

## Quality-control checklist

- Confirm the intended input and record-monitor path before recording.
- Keep the raw lead separate and dry; only the copied lead has the starter insert chain.
- Confirm that vocal source tracks route through BUS VOCALS, vocal effect returns route directly to MIX BUS, and music sources and returns route through BUS MUSIC.
- Turn on only the sends that serve the arrangement; check vocal intelligibility, delay repeats, low-end buildup, harshness, and peaks.
- Compare processing at matched levels, then recheck fader balance, reference level, quiet playback, and mono/translation.
- Save a new version before making a genre or artist-specific variant.

## Source crosswalk

These notes retain the transcript-derived source material, including timestamps where available:

- Track organization, signal flow, placeholder tracks and returns: [Lesson 9](../../theory/fundamentals-of-mixing-lesson-9-session-organization.md), [Lesson 10](../../theory/fundamentals-of-mixing-lesson-10-mix-signal-flow-and-three-tier-mix-structure.md), and [Building a Mix Template Parts 1](../../theory/building-mix-template-from-scratch-part-1-tracks-buses-routing.md), [2](../../theory/building-mix-template-from-scratch-part-2-plugins-mix-group-buses-parallels-placeholders.md), and [3](../../theory/building-mix-template-from-scratch-part-3-placeholder-tracks-effects-returns.md).
- Gain, signal flow, mapping, hierarchy, references, levels and panning: [Lesson 11](../../theory/fundamentals-of-mixing-lesson-11-gain-structure-of-a-mix.md), [Lesson 12](../../theory/fundamentals-of-mixing-lesson-12-mix-mapping.md), [Lesson 13](../../theory/fundamentals-of-mixing-lesson-13-mapping-your-mix-creating-a-vision-and-approach.md), [Lesson 14](../../theory/fundamentals-of-mixing-lesson-14-using-reference-mixes.md), and [Lesson 15, Part 1](../../theory/fundamentals-of-mixing-lesson-15-levels-and-panning-part-1.md) and [Part 2](../../theory/fundamentals-of-mixing-lesson-15-levels-and-panning-part-2.md).
- EQ and compression decisions: [Lesson 16, Part 1](../../theory/fundamentals-of-mixing-lesson-16-high-pass-filters-low-pass-filters-subtractive-eq.md) and [Part 2](../../theory/fundamentals-of-mixing-lesson-16-high-pass-filters-low-pass-filters-subtractive-eq-part-2.md), [Lesson 17, Part 1](../../theory/fundamentals-of-mixing-lesson-17-functional-compression-part-1.md) and [Part 2](../../theory/fundamentals-of-mixing-lesson-17-functional-compression-part-2.md), [five frequency bands](../../theory/mixing-with-mike-mixing-in-the-five-frequency-bands.md), and [compressor attack and release](../../theory/mixing-with-mike-defining-compressor-attack-release-times.md).
- Effects, reverb categories, early reflections, and effect ducking: [reverb setup](../../theory/mixing-tip-how-to-set-up-a-reverb-sound.md), [reverb categories](../../theory/reverb-categories-when-to-use-halls-rooms-plates-chambers-springs-nonlinear.md), [early reflections](../../theory/mixing-tip-creating-depth-with-early-reflections.md), and [sidechain compression on delays and reverbs](../../theory/devon-terrell-sidechain-compression-delays-reverbs.md).
- Recording separation and vocal monitoring: [Gunnr transcript research](../../theory/gunnr-how-to-sound-transcript-research.md) and [Studio One vocal playbook](../../theory/gunnr-studio-one-vocal-skill.md).
- The full list of saved notes is in the [theory index](../../theory/README.md).

## Validation limits

Generated by adapting the existing Studio One 4.6.2 starter and its installed factory channel structures. The archive, XML, track names, plugin references, sends, and routing were checked offline. The vocal effect returns were also confirmed on the Studio One mixer as direct outputs to MIX BUS. No vocal recording or mix was auditioned, so sound quality and artist-specific settings remain unconfirmed.
