# Attaway Audio: How to Use a Gate — Controls, Application, and the Key Input

## Metadata

- **Type:** YouTube tutorial/clip transcript (auto-generated, cleaned); an excerpt from the speaker's "Worship Sound Wisdom" course
- **Series:** Standalone; a sneak peek from Worship Sound Wisdom, on the Attaway Audio channel
- **Speaker:** Worship-sound instructor ("Attaway Audio"), speaking in first person; teaches from a whiteboard-style drawing and then demonstrates in Studio One on a snare drum
- **Topic:** What a gate is, how it differs from a compressor, its controls (threshold, range, attack, release, hold, key/high-pass filter), and how to set it on a snare and on vocals in a noisy stage environment
- **Intended audience:** Worship/live-sound engineers and mixers dealing with noise, bleed, and drum-ring issues; students of the Worship Sound Wisdom course
- **Format note:** Whiteboard-style diagrams (threshold/1:1 line, waveform, gain-reduction graph) followed by a DAW demo in Studio One. Specific settings are given aloud (range 41–44 dB, then ~10 dB; attack 0.05 ms; release ~300 ms; hold ~285 ms). Large "[Music]" stretches.

## Summary

The speaker opens with a candid position: he doesn't use gates often, because if he has to, it's probably covering up a problem he could solve another way — but if you can't fix it otherwise, here's how gates work. He contrasts a gate with a compressor: a compressor pushes the signal down *above* a threshold, while a gate turns the output down *below* a threshold and opens to 1:1 above it, letting you remove hiss, cymbal bleed in toms, or a snare's unwanted ring. He explains the controls: threshold (where the gate opens), range (how far down it turns the signal), attack (how fast it opens), release (how fast it closes), and hold (how long it stays open before releasing). On a snare demo in Studio One, he shows the gate letting through only the hits and cutting ghost notes, then lowering the threshold so ghost notes open the gate. He argues for modest range settings (~10 dB, maybe 5–20 dB) rather than extreme gating, because when a gate opens, the noise can jump out by the full range. He then demonstrates slow attack (losing the initial transient) and fast vs. slow release and hold. Practical applications: gating vocals on a stage with a loud kit and poor drum shield, using a lower threshold so the singer opens the gate when projecting into the mic; and using the gate's key input / high-pass filter so low rumble doesn't trigger the gate, or so only a tom's stick hit opens it. He closes with a pitch for the Worship Sound Wisdom waiting list and a subscribe request.

## Key Claims

1. He doesn't use gates often, because needing one usually means covering up a problem that could be solved another way — but if you can't fix it otherwise, gates are the tool.
2. A compressor pushes the signal down above a threshold; a gate turns the output down below a threshold and opens to 1:1 above it.
3. Gates are useful for hiss, cymbal bleed in toms, and unwanted snare ring when the drummer won't tune or tape the drum.
4. The gate's controls are threshold (where it opens), range (how far down it turns the signal), attack (how fast it opens), release (how fast it closes), and hold (how long it stays open before releasing).
5. Range is best kept modest — around 10 dB, maybe 5–20 dB — rather than fully gating, because when the gate opens, noise can jump out by the full range (e.g., 40 dB).
6. A slower attack can miss the initial transient: the gate is still triggered by it, but the transient doesn't come through.
7. Release and hold shape how long the tail/ring/cymbals hang before the gate closes; a long hold keeps the gate open before releasing at the chosen release time.
8. A useful application is gating vocals on a stage with a loud kit and poor drum shield: keep a lower threshold so the singer opens the gate when projecting into the mic, ducking the drums when they're not.
9. The gate's key input / high-pass filter controls what the gate "looks for or ignores": filtering lows prevents rumble from triggering it, and rolling up the high-pass so only the stick hit opens a tom gate.
10. If he can get away with not using gates, he will; gates are a fallback for noisy environments.

## Glossary

- **Gate:** A dynamics processor that turns the output down when the input is below a threshold and opens (1:1) above it.
- **Compressor:** Pushes the signal down above a threshold; contrasted with the gate.
- **Threshold:** The level at which the gate opens (and below which it turns down); also the compressor's trigger level.
- **1:1 line:** Unity gain — the gate does nothing above the threshold.
- **Range:** How far down the gate turns the signal when closed (e.g., −30 dB, 41–44 dB, ~10 dB in his preferred use).
- **Attack time:** How long the gate takes to open fully after the signal breaches the threshold.
- **Release time:** How long the gate takes to close after the signal falls below the threshold.
- **Hold time:** How long the gate stays open before it begins to release.
- **Gain reduction:** The amount the gate is turning the signal down; drawn on a graph from 0 dB down to −30 dB in the lesson.
- **Ghost notes:** Low-level snare notes between hits; the gate can cut them or let them through depending on threshold.
- **Ring / game:** The unwanted snare ring/tail after the hit (transcript "game" is a mis-transcription of "ring").
- **Downward gate:** The standard gate described — turning down below threshold.
- **Key input / key filter:** What the gate is "looking for or ignoring" when opening/closing; includes a high-pass filter.
- **High-pass filter (on the key):** Filters low frequencies from triggering the gate.
- **Studio One:** The DAW used for the demo.
- **Worship Sound Wisdom:** The speaker's course; this clip is a sneak peek.
- **Attaway Audio:** The channel/brand.
- **Drum shield:** A physical barrier around a drum kit on stage; poor shields let more drums into vocal mics.
- **Mic technique:** Singers projecting into the mic so they open the vocal gate.

## 1. Intro

- **Secret:** He doesn't use gates that often — if he has to, it's probably covering up a problem he can solve another way. But if you can't fix it otherwise and need to use them, here's how they're set up.
- This is a sneak peek into **Worship Sound Wisdom**: what the controls do, how to apply them, demonstrated on a snare drum.

## 2. What Is a Gate

- **Compressor recap:** The signal reaches a threshold, and above it the compressor pushes the signal down (1:1 would be no compression; 3:1 pushes down above the threshold).
- **Problem gates solve:** Noise we want to push down that's lower level than what we want to let out — hiss, or toms where we don't want cymbal bleed and only want the gate open when the drummer hits.
- **Gate behavior:** Set a threshold; the gate turns down the output when the input is below that point. The input comes in turned down, then when it reaches the threshold the gate opens, and above it we're at 1:1. So the gate turns down below the threshold and opens to 1:1 above it.

## 3. How a Gate Works

- **Waveform example:** Low-level hiss, then the singer sings (all this signal), then back down to hiss. With a gate whose threshold is set and range turning the signal down, it stays down until the signal breaches the threshold — that's the gate's range.
- **Range:** How much it turns the signal down.
- **Attack:** How long it takes, once the threshold is breached, to open all the way. Slow attack = the signal comes up but waits to open fully; fast attack = it opens right away. Difference between slow and fast attack is how quickly it opens after the threshold is reached.
- **Snare ring example:** A snare hit has a snap we like but a long ring we don't (and the drummer refuses to tune or tape the drum). With a fast attack, set the threshold so it's pushed down until the hit, then opens to 0 dB gain reduction. As the signal falls below the threshold:
  - **Fast release:** Pushed back down all the way very quickly.
  - **Slow release:** Pushed down slowly before fully down.
  - **Hold:** Stays open (not turning down) for a while before releasing.
- **Gain-reduction graph:** 0 dB gain reduction at top; range set to −30 dB means gain reduction sits at −30 until the gate opens, jumps to 0, and the signal does its thing. As it falls below the threshold, fast release returns it to −30 and stays; slower release fades down; hold keeps gain reduction at 0 a little longer before releasing. Fast release + long hold looks similar to a slow release but isn't identical on the release part.
- **Summary:** That's downward gating — turning down noise or only letting the signal open above a threshold.

## 4. Gate Controls (Studio One Demo)

- **Plugin:** Studio One gate with threshold, attack, release, and range controls.
- **Gate off:** The snare has hits and ghost notes in between.
- **Gate on:** Only the hits get through; threshold set so only the hits open the gate; range 44 or 41 dB (turned down quite a bit, basically inaudible/not heard in the mix).
- **Lowering the threshold:** The gate opens sooner; ghost notes start to open the gate because they're at a lower level.
- **Range preference:** He usually sets range between ~10 and 5 dB, maybe 20 — he doesn't like fully gating, because when the gate opens, the noise he's gating might jump out for a second by 40 dB. He moves it to ~10 dB, more in line with what he'd do for toms or vocals.
- **Attack:** Set to 0.05 ms. Lowering the threshold and slowing the attack means the initial hit doesn't come through — the gate isn't open in time; you only get the back end, even though the initial transient triggered it. He returns it to fast because we're dealing with transients.
- **Release:** ~300 ms; speeding it up and slowing it down shows the difference — slowing it lets the snare ring and cymbals hang out longer before closing.
- **Hold:** How long it holds before clamping down; with a normal release, turning up hold keeps it open for a second, then it releases at the selected time. Fast release + long hold, and slow release + long hold (holding ~285 ms then releasing slowly), are demonstrated.
- **Use case:** Helpful for getting rid of noise when someone isn't playing — ducking the noise during rests while staying open while they play.

## 5. Gate Vocals

- **Position:** If he can get away without gates, he will — but if he has to, this is the idea.
- **Stage scenario:** A drum kit on stage, lots of vocals, and not a great drum shield — gate the vocals a little, with a lower threshold, so when the singer is hanging out with the mic out there you're not getting tons of drums; the gate ducks that down. Hopefully they have good mic technique and project into the mic, pushing it open while they sing.

## 6. Gate Key Input

- **What it is:** The gate's key input / high-pass filter is what the gate is looking for or ignoring when it opens and closes.
- **High-pass on the key:** The gate won't look at low frequencies to open; with a lot of rumble on a mic, you can keep a lower threshold in general if you filter the lows from triggering the gate, so other stuff doesn't trigger it.
- **Tom example:** You might want only the stick hit to open the gate, so roll up the high-pass filter quite a bit so only the initial stick hit opens it.
- **Close:** Hopefully that was helpful — know what a gate does and how to use it next time you're mixing in a noisy environment.
- **Promo:** Worship Sound Wisdom waiting list via the link in the description; subscribe; "we'll see you back here next time on Attaway Audio."

## Editor's Notes (not from the speaker)

**Transcription fixes**

- "this game that hangs on" → "this ring that hangs on"; "game reduction" → gain reduction; "your tank time" → your attack time; "Heol" → hold; "chien" → change; "trim" in "hold trim" → hold time; "reason range" → reasonable range; "attess" → act of; "drone threshold" → drawn threshold (whiteboard drawing); "Bas"/"roads" not present.
- "worship sound wisdom of course" → Worship Sound Wisdom course; "Attaway audio" → Attaway Audio.
- "0.05 milliseconds" retained as stated (likely 0.05 ms attack); "300 milliseconds" and "285 milliseconds" retained as stated.
- "41 or 44 decibels" / "44 or 41 decibels" retained as stated.
- "Studio One" retained as the DAW.
- Whiteboard diagram details (threshold/1:1 line, gain-reduction graph with 0 dB and −30 dB) are reconstructed from his narration; the drawings are not visible.
- Timestamps, "Search transcript," and "Sync to video time" removed.
- "[Applause]" at the end is a transcript artifact, not part of the lesson.

**Possible factual/disputed points (speaker's version retained in body)**

- **"A compressor pushes the signal down above a threshold":** Standard behavior; the ratio/1:1 framing is a simplification appropriate to the lesson.
- **"If I have to use a gate, it's probably covering up a problem":** His stated philosophy/position, not a rule; he immediately gives legitimate use cases (noisy stage, bleed, rumble).
- **"Range 10 dB, maybe 5–20":** His preference; the "40 dB jump-out" concern is a real artifact of deep gating, but the exact numbers are his taste.
- **"0.05 ms attack":** An extremely fast attack; retained as stated but may be plugin-specific or a mis-transcription of a different value.
- **Gating vocals on stage:** A common live-sound technique, but it depends on mic technique and gain-before-feedback; his caveat about projection is appropriate.

**Inferences made**

- "Game" is consistently a mis-transcription of "ring" (snare ring), based on context ("it's got this game that hangs on for a while," "the ring of the snare").
- "Drone threshold" is inferred to be "drawn threshold" from the whiteboard explanation.
- The whiteboard section is inferred to describe a compressor ratio graph and a gate gain-reduction graph, based on his narration.
- "Worship Sound Wisdom" is inferred to be the course name; this clip is an excerpt from it.
- "Attaway Audio" is inferred to be the channel/brand name.

**Missing from the transcript**

- All audio examples, the Studio One screen, the gate plugin UI, and the whiteboard drawings — the transcript cannot convey what the snare sounded like gated vs. ungated or what the diagrams showed.
- Exact plugin settings beyond those he says aloud; the gate model is not named.
- The Worship Sound Wisdom course content beyond this clip.
- This is a standalone Attaway Audio tutorial/clip, not part of the "Second Fundamentals of Mixing" course or the earlier mixing-tip videos; it should not be conflated with them.