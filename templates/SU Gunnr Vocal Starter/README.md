# SU Gunnr Vocal Starter

This is a reusable Studio One song starter built from transcript-backed workflow ideas in the [Gunnr research note](../../theory/gunnr-how-to-sound-transcript-research.md). The shareable native song is [SU Gunnr Vocal Starter Shareable.song](SU%20Gunnr%20Vocal%20Starter%20Shareable.song). The original local project remains untouched.

## Changes made

- No routing or insert changes were made in this pass. This remains a minimal five-track recording starter, separate from the fuller baseline and Waves Favorites mix template.
- Kept its serial Analog Delay and Room Reverb on the ad-lib track. Those are inserts, not shared return sends, so they do not follow the mix-bus return routing used by the other templates.

## Session setup

- Studio One Professional 4.6.2.58729
- 44.1 kHz, 24-bit
- 4/4, 91 BPM placeholder, key unset
- No audio or vocal takes are included
- The song was saved in Studio One with File → Save As Template as “SU Gunnr Vocal Starter”; the shareable copy has neutral artist and creator metadata

## Track layout

| Track | Use | Starting inserts |
| --- | --- | --- |
| 01 RAW LEAD - RECORD DRY | Capture and keep the clean source take | None |
| 02 LEAD FX - COPY HERE | Copy a take here for tuning and vocal processing | Pro EQ → Compressor → DeEsser Mono |
| 03 DOUBLES - PACKING | Record or copy doubles separately; set level and pan per arrangement | None |
| 04 AD-LIBS - THROWS | Keep ad-lib takes separate from the lead | Analog Delay → Room Reverb |
| 05 BEAT - IMPORT HERE | Import the stereo beat or instrumental | None |

Every channel currently routes to Main. The vocal tracks use the session’s Input L assignment and the beat track uses Input L+R. Confirm or change those assignments to match the audio interface and microphone on the device where the song is opened.

## Use it

1. Open the .song file in Studio One and change the placeholder tempo and key to match the beat.
2. Confirm the vocal input. Record the clean take on track 01 with no vocal inserts.
3. Copy the take to track 02 for processing. Keep the original take on track 01 so tuning or processing can be changed later.
4. If monitoring through effects, enable monitoring on only the intended vocal path. Turn off the other path’s monitoring to avoid hearing a doubled live signal.
5. Record doubles and ad-libs on their own tracks. Adjust their level and pan in the arrangement; use delay and reverb only as much as the part needs.
6. Tune EQ, compression, de-essing, and effects while listening with the beat. Check the output for harsh S sounds, muddy low end, distracting repeats, and peaks.
7. Save a new version before making a style-specific variant.

The Analog Delay and Room Reverb are active at Studio One’s inserted defaults. The delay default is quite wet; lower its Mix control before use and adjust both effects by listening. The EQ is flat, and the dynamics and de-esser are uncalibrated starting points. None of these defaults are presented as Gunnr’s artist-specific settings.

## Validation and limits

The starter was created and saved in Studio One Professional 4.6.2.58729. The session contains the five named tracks and embeds the five effect presets listed above in the .song archive. This validates that the layout and plugin chain load in the current Studio One installation.

No vocal recording or beat was supplied, so the sound has not been auditioned or judged. This is a routing and workflow starter, not a finished artist preset. The source evidence is limited to the available auto-generated transcripts; one transcript export was garbled and excluded. See the [research note](../../theory/gunnr-how-to-sound-transcript-research.md).
