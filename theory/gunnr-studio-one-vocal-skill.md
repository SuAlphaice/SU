# Studio One Vocal Template Playbook

This playbook turns the reviewed transcript evidence in [Gunnr “How to Sound Like” research](gunnr-how-to-sound-transcript-research.md) into a repeatable Studio One workflow. The evidence set is incomplete and transcript-only; see the scope note before using a style-specific rule.

## Operating procedure

1. **Choose the goal and source.** Identify the requested artist or vocal role, then use only a matching reviewed video and timestamp from the research note. If there is no matching source, label the work as a general vocal workflow and do not invent artist-specific settings.
2. **Check the available effects.** Use [the confirmed plugin inventory](../plugins/README.md) before adding an effect. A tool named in an FL Studio transcript is not evidence that the user owns it or that it works in Studio One. Prefer effects actually verified in the user’s Studio One install.
3. **Build a clean session layout.** Start with separate tracks for a dry raw lead, processed lead, doubles/packing, ad-libs, and stereo beat. Rename or add parts if the requested arrangement needs them. Keep the original vocal take separate from the processed copy.
4. **Set recording and monitoring safely.** Map the microphone input to the actual device. Record the raw take without vocal inserts. If live monitoring is needed, enable only one of the dry/processed vocal paths at a time to prevent a doubled signal. After capture, copy the event to the processed path.
5. **Shape the lead with the voice and beat.** Use EQ, compression, de-essing, and tuning only as needed. For a bright target, increase clarity while controlling S sounds and peaks. Match tuning to the beat key; keep spoken retune/humanize numbers attached to the exact source style and plugin. Treat plugin order and default values as implementation choices unless a transcript states them.
6. **Shape doubles and ad-libs separately.** Keep these takes on their own tracks. Set their level and pan in context. Use delay or reverb only when the part benefits; start modestly and compare wet/dry. Change the effect or track treatment by part rather than applying every effect to every vocal.
7. **Keep performance and arrangement in the loop.** Beat selection, key, delivery, punch-ins, register, and the number of layers can affect the result as much as the effects. Do not promise that a plugin chain alone will reproduce an artist.
8. **Save the reusable result.** Store the Studio One .song file under templates in its own named folder. Include a README with the purpose, track map, installed plugin requirements, input assumptions, host defaults, instructions, and known limits. Avoid including source audio unless requested.

## Required quality-control loop

Run this review after assembling the session and again after any requested changes. Correct every deficiency that can be corrected before delivery.

- **Evidence:** Each artist-specific technique, parameter, or sonic target has a source video link and timestamp. Unsupported details are removed or labeled as a local experiment.
- **Plugin fit:** Every inserted plugin is confirmed in the current Studio One inventory. Referenced but unverified plugins are clearly labeled.
- **Routing:** A dry source track remains available; processing is on a separate path; doubles, ad-libs, and beat have clear roles; inputs are assigned to the user’s device.
- **Monitoring:** No simultaneous dry and processed live monitor paths create doubled latency or echo.
- **Sound checks:** With a real take and beat, listen for harsh S sounds, muddy low end, distracting delay/reverb, tuning artifacts, and peaks. Adjust effects and levels and repeat the check. Do not call the sound validated without this audition.
- **Portability:** Save the song, reopen or inspect it in Studio One, and confirm the expected tracks and effects are present. Record the Studio One version and any unresolved plugin dependencies.
- **Source completeness:** Report how many relevant videos have usable transcripts and any excluded or unreviewed sources.

## Current tested starting point

[SU Gunnr Vocal Starter](../templates/SU%20Gunnr%20Vocal%20Starter/README.md) has the five base tracks and Studio One native effects. It was created and saved in Studio One Professional 4.6.2.58729. No vocal or beat was available, so only the session structure and plugin loading were checked; the audio quality-control step remains for the first real recording.
