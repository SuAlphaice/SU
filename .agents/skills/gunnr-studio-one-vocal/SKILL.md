---
name: gunnr-studio-one-vocal
description: Build and quality-check transcript-grounded Studio One vocal templates based on the reviewed Gunnr “How to Sound Like” tutorials. Use when creating or adapting a vocal session for these artist-inspired workflows.
---

# Gunnr Studio One Vocal Workflow

Use the repository’s [source notes](../../../theory/gunnr-how-to-sound-transcript-research.md) and [operating playbook](../../../theory/gunnr-studio-one-vocal-skill.md). The evidence is limited to 12 usable auto-generated transcripts; one retrieved transcript was garbled and excluded, and the remaining title matches are unreviewed.

## Steps

1. Identify the requested vocal goal and select the matching reviewed transcript. Keep every source-specific claim tied to its video and timestamp. If there is no relevant source, call the result a general vocal setup and avoid invented artist settings.
2. Check [the Studio One plugin inventory](../../../plugins/README.md). Use only effects confirmed on the current device. A plugin named in a tutorial is not proof of ownership or compatibility.
3. Create separate tracks for a clean raw lead, processed lead, doubles/packing, ad-libs, and beat. Keep the clean source take for later changes.
4. Confirm the microphone input. Record the dry take on the raw path. When monitoring live, enable one vocal monitoring path at a time. Copy the take to the processed track after recording.
5. Build the lead chain from available EQ, compression, de-essing, and tuning effects. Match tuning to the beat key and the intended delivery. Treat numeric settings as source-specific, not universal. Do not claim that an effect order or default value came from Gunnr unless the transcript says so.
6. Keep doubles and ad-libs separate. Set level and pan in context; use delay and reverb only as needed for the part. Consider delivery, register, beat choice, and layering alongside processing.
7. Save the Studio One song under templates in its own folder, with a README covering the track map, effect requirements, input assumptions, host defaults, use steps, and limits.

## Quality-control loop

After building the session and after every requested change, check the output against these rules and fix deficiencies before delivery:

- Every artist-specific rule and setting has a video and timestamp citation.
- No unverified plugin is treated as installed.
- The clean lead stays dry and separate; doubles, ad-libs, and beat have clear tracks.
- Input routing matches the actual audio device; only one live vocal monitor path is active.
- With a real vocal and beat, check S sounds, low-end buildup, tuning artifacts, effect level, and peaks. Adjust and listen again.
- Save and reopen or inspect the .song file; confirm its track names and inserted effects.
- State the transcript coverage and whether an actual audio audition was completed.

The current starter has been structurally validated in Studio One Professional 4.6.2.58729. No vocal or beat was supplied, so do not claim that its sound has been auditioned or validated.
