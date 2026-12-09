# Five Piece: How to Clean Up Vocal Recordings Using a Gate (Waves C1)

## Metadata

- **Type:** YouTube tutorial video transcript (auto-generated, cleaned)
- **Series:** Standalone weekly tutorial from the channel "Five Piece" (producer/engineer "Five Piece"); not part of the "Second Fundamentals of Mixing" course
- **Speaker:** Five Piece, producer and engineer, speaking in first person; demos in Pro Tools using the Waves C1 gate on a vocal track
- **Topic:** Using a gate/expander to clean up noisy vocal recordings — why he uses vocal gating, what a gate is vs. a compressor/expander, and the controls (gate open/threshold, gate close, floor, attack, release, hold) demonstrated on the song "Dead Inside" by Cash Flow and Erratics
- **Intended audience:** Artists, producers, and engineers recording themselves who want cleaner vocals without editing silences to death
- **Format note:** Screen-recording demo in Pro Tools with the Waves C1; specific settings shown visually but described qualitatively. A mid-roll promo for a free funding ebook interrupts early; large "[Music]" stretches.

## Summary

Five Piece addresses noisy self-recorded vocals — background hiss, headphone bleed, breaths and air — and shows how to clean them up with a gate rather than editing out every silence. He explains that editing silences can sound jarring, while a gate suppresses noise more naturally and keeps the performance feeling intact. After a promo for his free funding ebook, he loads the Waves C1's "Perfect Voice Over Gate" preset as a starting point, stressing that no preset works perfectly and must be adjusted per vocal. He distinguishes dynamics tools: a compressor reduces dynamic range (making loud and quiet more even, "gluing" things), while expanders and gates increase dynamic range — an expander reduces volume below a threshold, a gate mutes it entirely (the backyard gate analogy: it's either open or closed). He explains that "gate open" is the threshold, and the "gate close" can be set separately to let the gate stay open longer, making the result less choppy and more transparent. He introduces the "floor": infinite floor mutes everything below the threshold (a hard close), while raising the floor leaves some level and creates smoother transitions into silences and breaths — he recommends having some floor. Attack and release are standard dynamics controls (how fast the gate reacts and lets go), and hold keeps the gate open longer, possibly letting sounds through that wouldn't otherwise pass. He demonstrates extreme settings to show what *not* to do (choppy, in-and-out vocal), then shows a smooth, transparent setup. He notes gates can also be used creatively with sidechain, but for vocal cleanup, transparency is the goal.

## Key Claims

1. Editing out silences can sound jarring and stand out; a gate is a more natural way to suppress noise you don't want on a vocal track (breaths, air, headphone bleed).
2. The Waves C1's "Perfect Voice Over Gate" preset is a useful starting point, but no preset works perfectly — you must adjust it to the vocal.
3. A compressor reduces dynamic range (loud quieter, quiet louder, more uniform, "glues" things); expanders and gates do the opposite and increase dynamic range by reducing or muting signals below a threshold.
4. An expander reduces volume below the threshold; a gate mutes it altogether — like a backyard gate that is either open or closed.
5. "Gate open" is the threshold — the level the vocal must pass to be audible; setting it too high causes a choppy, in-and-out vocal.
6. "Gate close" can be set separately from gate open; a looser close lets the gate stay open a bit longer, reducing choppiness and making the result more transparent.
7. The "floor" controls how hard the close is: infinite floor mutes everything below the threshold, while a raised floor leaves some level for smoother transitions into silences and breaths — he recommends having some floor.
8. Attack and release are standard dynamics controls (how fast the gate reacts and lets go); hold keeps the gate open longer and may let sounds through that wouldn't otherwise pass.
9. For vocal cleanup the goal is transparency — the gating shouldn't be super noticeable; if you want it noticeable, that's a production/sidechain effect, not cleanup.
10. Setting the gate incorrectly creates more problems than it solves — a choppy vocal that's in and out and not fully present.

## Glossary

- **Gate:** A dynamics processor that mutes (or reduces) the signal when it falls below a threshold; either open or closed.
- **Expander:** A dynamics processor that reduces volume below a threshold rather than fully muting; increases dynamic range.
- **Compressor:** Reduces dynamic range — makes loud sounds quieter and quiet sounds louder, making levels more uniform ("glues" things).
- **Dynamics control:** The category of processors (compressor, expander, gate) that manage signal level over time.
- **Threshold / gate open:** The level the signal must pass for the gate to open; in the C1, the "gate open" setting.
- **Gate close:** A separate setting for the level at which the gate closes; can differ from gate open to keep the gate open longer.
- **Floor:** How far down the gate turns the signal when closed; infinite floor = full mute (hard close), raised floor = partial reduction (smoother).
- **Attack:** How fast the gate reacts and lets sound through.
- **Release:** How fast the gate lets go and returns to a reduced/natural state.
- **Hold:** How long the gate stays open before releasing; can let sounds through that don't technically pass the open point.
- **Choppy:** The undesirable in-and-out vocal sound from a badly set gate.
- **Transparent:** The goal for vocal cleanup — gating that isn't noticeably audible.
- **Waves C1:** The gate/compressor plugin used in the demo; includes the "Perfect Voice Over Gate" preset.
- **Perfect Voice Over Gate:** A C1 preset used as a starting point.
- **Pro Tools:** The DAW used in the demo.
- **Sidechain:** Using an external signal to trigger the gate; the speaker notes it's useful for creative production effects.
- **Noise floor:** The background noise level; raising the gate's floor leaves some of it for smoother transitions.
- **Headphone bleed:** Headphone audio leaking into the vocal mic; a noise source the gate can suppress.
- **Ad-lib:** A background vocal phrase that can fill a gap and mask gating artifacts (he notes one masks the difference in his demo).
- **Dead Inside:** The demo song by Cash Flow and Erratics.
- **Five Piece:** The speaker's artist/producer name.
- **Free funding ebook:** The speaker's nine-page ebook on six places artists can find funding; promoted mid-video.

## 1. Introduction

- Hook: self-recorded vocals are sometimes too noisy — background stuff you want to clean up — and today's video shows how to do it with a gate.
- **Mid-roll promo:** A free nine-page ebook breaking down six main places artists/professionals can find funding for studio time, mixing/mastering, and marketing; link below.
- Channel intro: Five Piece, producer and engineer extraordinaire; asks viewers to hit the bell and subscribe (new helpful video every week focused on making you sound better and getting paid for your music).
- Today: cleaning up vocal recordings using a gate, in Pro Tools.

## 2. Why I Use a Vocal Gate

- **Main reason:** He doesn't want to edit things to death or get rid of silences — partly laziness, but the truth is removing silence can be very jarring and stand out. A gate is a much more natural way to suppress noise.
- **Example:** When someone performs, you want their vocal, but when they back off to breathe or stop and there's air or headphone bleed, you want to get rid of that.
- Demo song: "Dead Inside" by Cash Flow and Erratics; he'll break down the settings so you can use them in your own setup.

## 3. Waves C1 Gate Starter Preset

- **Easy setup:** In the C1, load the "Perfect Voice Over Gate" preset (what he has), then adjust settings based on your vocal.
- **No preset is perfect:** It's a starting point you'll want to adjust.
- **Other plugins:** If you're not using the C1, don't worry — he breaks down the settings; labels may differ but the concepts transfer.

## 4. What Is a Gate and How Does It Work?

- A gate is a form of **dynamics control**, different from a compressor.
- **Compressor:** Reduces dynamic range — loud sounds quieter, quiet sounds a bit louder, more uniform/even in volume; that's why people say compression "glues" things together.
- **Expander and gate:** Both listed under expansion and gating; they do the opposite of compression and **increase dynamic range**. If a sound isn't loud enough to pass a threshold you set, it gets reduced or muted.
  - **Expander:** Reduces volume.
  - **Gate:** Fully mutes altogether.
- **Backyard gate analogy:** To get into someone's backyard through a gate/fence, the door has to be open; if it's closed, you can't get in. An audio gate works the same — either open or closed — and the threshold determines which.

## 5. Threshold / Gate Open

- **Gate open = the threshold:** "When is this going to open?" It's typically tied to a gate close, though not every plugin has that; in the C1 he can set the close a bit differently.
- **Signal level display:** The plugin shows Cash Flow's main vocal level up top — it's pretty loud/significant, and we don't want to cut, mute, or interfere with it; we want it clear, audible, and up front.
- **If set incorrectly:** It leads to a choppy vocal that's in and out and not fully there — it won't clean things up, it'll create more problems.
- **Extreme demo:** Pushing gate open high makes the threshold hard to pass; the vocal doesn't pass, so the expander/gate reduces the volume altogether. Set to a true gate, the vocal isn't audible at all — choppy, which is what you want to avoid. We want the vocal present; we're not doing this for an effect.
- **Takeaway:** Gate open and gate close are essentially the level the vocal needs to pass to be audible.

## 6. Gate Close

- **Adjusting the close:** The gate won't clamp down immediately — it lets the gate stay open a bit longer so the signal isn't reduced right away.
- **Tight close:** If close = open (as he has now), it starts reducing as soon as the signal falls below that level.
- **Demo:** Changing the close still sounds somewhat choppy, but not as choppy as when close equals open — the point is to make it sound more transparent. That's how he approaches setting his gate.

## 7. Floor

- **Floor:** Something you use when on a gate setting. Right now he has an **infinite floor**, which mutes anything below the gate open level — a hard close (e.g., anything below 40.2 gets muted altogether).
- **Raising the floor:** It no longer does a hard close — it mutes a little but leaves some level (the floor is a volume in dB), creating a smoother transition with silences and breaths.
- **Recommendation:** Have a bit of a floor so the volume isn't just clamped down and muted altogether — it transitions more smoothly.
- **Demo:** Playing with the floor, it sounds smooth; in a gap, he A/Bs the floor setting vs. reducing the floor to a complete mute. It's not super noticeable because there's an ad-lib filling the void, but with the ad-lib removed you get the idea.
- He undoes the change and resets.

## 8. Attack, Release, and Hold

- **Attack and release:** Standard dynamics settings — how fast the gate reacts and lets a sound through, and how fast it lets go/returns to a reduced or natural state.
- **Hold:** How long the gate holds open; it might let sounds pass that otherwise shouldn't, even though they don't technically pass the open point.
- **His typical setup:** An expander with nice smooth reduction, making sure there's a barrier/slack before the sound he's processing falls below the level. The vocal sits well above gate open; when it falls below (breaths, pauses), the expansion reduces volume gradually and slowly.
- **If using gate instead of expander:** Increase the noise floor so the volume isn't cut off abruptly but slightly reduced — smooth and, more importantly, transparent. You don't want it super noticeable unless you're doing something creative on the production side (gates can create cool effects, especially with sidechain).
- **For vocal cleanup:** This is the best approach.

## 9. Conclusion

- There you have it — a real effective way to clean up vocal recordings using a gate.
- If it helped: like, subscribe, and share it with someone it'll help; comment what you'd like to see in a future video so he can shoot that specifically for you.
- Sign-off: "Looking forward to helping you guys again soon — see you later. Peace. Five."

## Editor's Notes (not from the speaker)

**Transcription fixes**

- "five" / "peace five" are the speaker's sign-off/brand ("Five Piece"); retained as such.
- "breasts" → breaths ("silences or breaths"); "let's go" → lets go ("how fast something lets go"); "as a gate fully mutes" → "a gate fully mutes"; "the clothes" → the close; "the closer" → the close.
- "game reduction," "Bas," "roads," etc. from prior lessons do not appear here.
- "40.2" retained as the displayed threshold value (likely −40.2 dB).
- "erratics" retained as the artist name given ("Cash Flow and Erratics"); may be a group name.
- "Waves C1" / "c1 gate" standardized to Waves C1; "Perfect Voice Over Gate" retained as the preset name.
- Timestamps, "Search transcript," and UI text removed.
- The mid-roll promo is marked as such; it interrupts between the intro and the channel intro.

**Possible factual/disputed points (speaker's version retained in body)**

- **"Compression makes quiet sounds louder":** Standard downward compression does not literally raise quiet sounds; it reduces loud ones and makeup gain raises the whole signal, which perceptually makes quiet parts louder. His phrasing is a common simplification.
- **"Gates increase dynamic range":** True in the sense that gating/expansion lowers quiet passages relative to loud ones; the framing is pedagogical.
- **"Gate fully mutes":** Only with an infinite floor/hard close; he himself shows the floor allows partial reduction, which is the nuance he then explains.
- **"40.2":** The displayed value is read from the plugin; the sign/units aren't stated aloud.
- **"No preset works perfectly":** His position; reasonable, and he frames it as a starting point.

**Inferences made**

- "Gate open" and "gate close" in the C1 are inferred to correspond to threshold and a separate close threshold/hysteresis control, based on his description.
- "Floor" is inferred to be the C1's range/floor control determining attenuation depth.
- The song "Dead Inside" and artists "Cash Flow and Erratics" are as stated in the transcript; not independently verified.
- "Perfect Voice Over Gate" is inferred to be a factory C1 preset.
- The free ebook promo is inferred to be the speaker's own product; details are as stated.

**Missing from the transcript**

- All audio examples, the Pro Tools screen, the Waves C1 UI, and the exact settings — the transcript cannot convey how the vocal actually sounded at each setting, beyond his descriptions.
- The specific threshold/floor/attack/release/hold values beyond "40.2" and the qualitative descriptions.
- The full content of the free funding ebook and the sidechain creative techniques he alludes to.
- This is a standalone Five Piece tutorial, not part of the "Second Fundamentals of Mixing" course, the early-reflections tips, or the Attaway Audio gate lesson; it should not be conflated with them.