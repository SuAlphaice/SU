# Devon Terrell: Sidechain Compression on Delays and Reverbs

## Metadata

- **Type:** YouTube tutorial video transcript (auto-generated, cleaned)
- **Series:** Standalone tutorial from Devon Terrell (not part of the "Second Fundamentals of Mixing" course or the "Mixing with Mike" series)
- **Speaker:** Devon Terrell, engineer/educator, speaking in first person; demos in Pro Tools on a vocal, its quarter-note delay, and a reverb
- **Topic:** Using sidechain compression to duck delays and reverbs whenever the lead vocal is present, so the lead stays articulate and the effects fill the gaps — setup, routing, settings, and attack/release choices
- **Intended audience:** Mixers who want a cleaner vocal with effects that don't muddy the lead
- **Format note:** Demo-heavy with A/B comparisons (with/without sidechain). Uses Pro Tools and the Waves AR Comp (AR Comp / "Arch Comp"), in opto mode. Settings stated aloud: 2:1 ratio, ~3–5 dB target then ~6 dB gain reduction, fast-ish attack, medium-to-fast release. Large "[Music]" stretches; some spoken/sung rhythmic "pom dicky pom" demo syllables.

## Summary

Devon explains a common engineer technique: sidechain compressing delays and reverbs to the lead vocal. The problem is that a wet signal or delay sitting on top of the vocal all the time takes away from the vocal's articulation and muddies the mix. Sidechaining lets you say: whenever the lead vocal is present, duck the delay/reverb; when the vocal is gone, let the effect pop up and shine. He demonstrates on a classic setup — a reverb aux, a vocal, and a quarter-note delay with a compressor on the delay aux. Without sidechaining, the delay piles on top of the vocal and ruins diction; with sidechaining, the delay ducks whenever the lead sings and pops forward when the lead is gone, keeping the lead articulation intact up front while the delay fills dead spots — and it can create a "throw" effect. Setup in Pro Tools: send a copy of the lead vocal to Bus 7 at unity; on the delay, insert the AR Comp and set its sidechain key to Bus 7, so the compressor listens to the lead vocal. He targets a decent amount of compression (~3–5 dB, ending up at ~6 dB gain reduction), so the delay dips when the vocal hits, then he turns up the delay's gain so it feels stronger when the vocal is gone — but warns to be careful and creative with this. Settings: 2:1 ratio (nothing special, play with it), attack slightly fast so it gets out of the way quickly, and a medium-to-fast release so it comes back smoothly rather than jumping ("tiki bang"). He prefers opto mode for a smoother, more natural ramp-up; electro mode feels too jumpy. He then applies the same approach to a reverb, exaggerating the reverb to show the effect: with sidechain engaged, the vocal has more clarity and articulation and space before the reverb grabs it; the vocal only gets the fully wet reverb when nothing is there, filling the holes. He notes this can work for anything, is case-by-case (sometimes he doesn't use it at all), and is a good technique to have in your pocket for getting things out of the way without disrupting the mix. He closes by inviting comments/questions and signs off as Devon Terrell.

## Key Claims

1. Sidechain compressing delays and reverbs to the lead vocal is a common engineer technique used to clean up the sound.
2. A wet signal or delay sitting on top of the vocal all the time takes away from the vocal's articulation and muddies the mix.
3. Sidechaining lets you duck the delay/reverb whenever the lead vocal is present, and let it pop up and shine when the vocal is gone.
4. In the demo without sidechain, the delay piles on top of the vocal and ruins diction; with sidechain, the delay ducks every time the lead sings and pops forward in the gaps, keeping the lead articulation intact up front.
5. The delay still serves its purpose in dead spots and can create a "throw" effect.
6. Setup: send a copy of the lead vocal to a bus (Bus 7) at unity; insert a compressor (AR Comp) on the delay and set its sidechain key to that bus so it listens to the lead vocal.
7. Target a decent amount of compression (~3–5 dB, ending up at ~6 dB gain reduction) so the delay dips when the vocal hits; then turn up the delay's gain so it feels stronger when the vocal is gone — but be careful and creative with it.
8. Settings: 2:1 ratio (nothing special, play with it); attack slightly fast so it gets out of the way quickly; medium-to-fast release so it comes back smoothly rather than jumping.
9. Opto mode sounds smoother and more natural for this; electro mode feels too jumpy.
10. The same approach works on reverb: with sidechain engaged, the vocal has more clarity, articulation, and space before the reverb grabs it; the vocal only gets the fully wet reverb when nothing is there, filling the holes.
11. This can work for anything and is a good technique to have in your pocket for getting things out of the way without disrupting the mix — but it's case-by-case, and sometimes he doesn't use it at all.

## Glossary

- **Sidechain compression:** Compressing a signal (here the delay/reverb) triggered by another signal (the lead vocal), so the effect ducks when the vocal is present.
- **Delay aux / reverb aux:** Auxiliary return channels carrying the delay and reverb.
- **Wet signal:** The processed (delay/reverb) signal.
- **Ducking:** Reducing the effect's level when the trigger signal is present.
- **Articulation / diction:** The clarity of the vocal's words and delivery, which the effects can obscure.
- **Bus 7:** The bus used to send a copy of the lead vocal to the compressor's sidechain.
- **Unity:** Send level at 0 dB (unity gain).
- **AR Comp / "Arch Comp":** The compressor used (Waves AR Comp), preferred for this technique because it's easy and sounds smoother in opto mode.
- **Sidechain key:** The control selecting which bus/signal the compressor listens to.
- **Pro Tools:** The DAW used; he notes the sidechain knob is specific to Pro Tools.
- **Gain reduction:** How much the compressor is turning the effect down; ~6 dB here.
- **Ratio:** Compression amount; 2:1 here.
- **Attack:** How quickly the compressor engages/ducks the effect.
- **Release:** How quickly the compressor lets go, letting the effect come back up.
- **Opto mode:** An optical-style compression mode; smoother, more natural.
- **Electro mode:** An electronic-style mode; feels jumpier.
- **Throw:** A creative effect where the delay/reverb pops forward in a gap, like a vocal throw.
- **Fully wet signal:** The reverb/delay at full level, heard when the vocal is absent.
- **Filling the holes / dead spots:** The effect filling gaps in the arrangement.
- **Case-by-case:** His note that this technique isn't always used.

## 1. Explaining the Use of Sidechain Compression

- **The technique:** Sidechain compressing delays and reverbs to the lead vocal is very common among engineers.
- **Why:** Engineers use it to clean up the sound. A wet signal, delay, or reverb on the sound all the time takes away from the vocal's articulation — you want the lead vocal to shine before the reverb takes over and muddies the mix. Same for a quarter-note delay that sits on top of the vocal from time to time.
- **What sidechaining does:** It lets you tell the wet/delayed signal: "Anytime you hear my lead vocal, duck down. When the lead vocal is gone, pop up and shine through."
- **Setup:** A classic setup — a reverb aux, a vocal, and a delay aux with a compressor. He'll explain the setup and then let you hear it.

## 2. Hearing It Without Sidechain

- **Without sidechain:** Pay attention to the delay on the lead vocal ("pom dicky pom…"). You can hear moments where the lead vocal is going but the delay piles on top and ruins the diction and articulation of the vocal.
- **With sidechain:** The compressor listens to the lead vocal; whenever it hears the lead, it compresses the delay, bringing it down, and when the lead isn't there, it pops back forward as the compression releases.
- **Demo:** With sidechain on, the delay ducks every time the lead vocal shines through and pops forward when the lead is gone for a second.
- **Why it's cool:** You can get creative with the sonics, but ultimately it keeps the lead vocal articulation intact up front and not muddied, while the delay serves its purpose in dead spots. The delay is still heard throughout but much quieter and tucked in; when it's time to shine and fill a hole, it pops forward. It can also create a throw effect.

## 3. How to Set Up Sidechain Compression

- **Send:** On the lead vocal, set up a send to Bus 7 (nothing special — just the bus he chose), at unity (0).
- **Compressor:** On the quarter-note delay, insert the AR Comp. In Pro Tools, find the sidechain knob/key and set it to Bus 7 — so the AR Comp listens to the signal from Bus 7, which is the lead vocal copy.
- **Settings:**
  - Wanted a decent amount of compression — he was shooting for ~3–5 dB, but ultimately went by what sounded cool (you can feel it duck and pop).
  - About **6 dB of gain reduction** on the delayed signal — the delay dips when it hears the lead vocal, giving the lead more prominence and presence.
  - **Gain:** Once the delay is tucked when the lead is there, he turns up the delay's gain a little so that when the vocal is gone, the delay feels even stronger and more prominent — "more of a rein to fly off the rails." He cautions to be very mindful/careful and says this is just an idea for how to be creative.
  - **Ratio:** 2:1 — nothing particular about it; play with it and find what sounds best.

## 4. The Attack and Release of the Sidechain Compression

- **Attack:** How quickly it compresses the signal. He wanted it slightly fast so when the lead vocal comes, it ducks at a significant rate and gets out of the way quickly.
- **Release:** How quickly it releases the compression. He wanted it to hold a little — a medium-to-fast release — so it feels smooth coming back up, rather than jumping out ("tiki bang"). Demo: smoother ramp-up in volume.
- **Opto mode:** He loves it in opto — smoother and more natural, more ramped up. In electro mode it feels too jumpy ("to each his own"). Everything else is as shown.

## 5. Applying It to Reverb

- **Exaggerating the reverb:** He exaggerates the reverb on the sound to demonstrate. A copy of the lead vocal still goes to Bus 7, and Bus 7 is set as the sidechain key on the reverb.
- **Goal:** Have a big reverb sound that gets out of the way of the vocal when it's there, but when it's not there, hear the reverb envelope get really huge and throw up in volume.
- **Without sidechain:** It's really washed out — the reverb covers and smears the vocal.
- **With sidechain engaged:** More clarity, understanding, and articulation from the vocal; the reverb is compressed a little to give the lead more space before the reverb grabs it. He notes he's exaggerating and wouldn't put that much reverb on the sound, but it shows what's happening: the reverb is pushed down when it hears the lead vocal, so the vocal only gets the fully wet signal when there's nothing there, filling the holes.
- **Use:** A cool technique to fill up space in a mix without disrupting what you want to lead — works for anything. It's case-by-case, and sometimes he doesn't use it at all, but it's a good technique to have in your pocket for getting things out of the way without disrupting the whole thing.
- **Close:** Hopes it was helpful; invites comments/questions/suggestions for other topics; signs off as Devon Terrell.

## Editor's Notes (not from the speaker)

**Transcription fixes**

- "side chain" / "side chain compression" → sidechain compression; "Arch Comp" / "armp" / "AR comp" → AR Comp (Waves AR Comp); "R compressor" → a compressor (likely AR Comp, based on context); "door" → DAW; "dog" → DAW ("find your side chain knob and your dog" → "find your sidechain knob in your DAW").
- "60dB" → 6 dB ("pushing it down 60dB at most" → ~6 dB); "3 to five" → 3–5 dB; "6 dB of gain reduction" retained.
- "tiki bang" retained as his onomatopoeia; "pom dicky pom" retained as demo syllables.
- "opto" / "electro" retained as AR Comp modes.
- "to each his own" retained; "here's where it gets a little bit important" retained.
- "rain to fly off the rails" → rein ("more of a rein to fly off the rails") — inferred; retained as his colorful phrasing.
- "Devon Terrell" retained as the speaker's name.
- Timestamps, "Search transcript," and "Sync to video time" removed.
- "[Applause]" is a transcript artifact, not part of the lesson.

**Possible factual/disputed points (speaker's version retained in body)**

- **"6 dB gain reduction" vs. "60dB":** The transcript says "60dB" once, but context ("dipping down… pushing it under") and his earlier "3 to five" target make ~6 dB the clear intent; corrected and flagged.
- **"AR Comp" in opto/electro modes:** The AR Comp does have opto/electro-style modes; his preference for opto is subjective.
- **"2:1 ratio — nothing in particular":** His starting point; ratio choice is taste-dependent.
- **"Attack slightly fast, medium-to-fast release":** His settings; the exact values aren't given, and he encourages experimentation.
- **Pro Tools-specific sidechain routing:** Correct that Pro Tools has its own sidechain key workflow; other DAWs differ.
- **"This can work for anything":** A generalization; he immediately qualifies it as case-by-case.

**Inferences made**

- "AR Comp" is inferred to be the Waves AR Comp, based on the name, opto/electro modes, and his preference for it.
- "Bus 7" is inferred to be an aux/bus send used purely as the sidechain trigger; the send is at unity.
- "Door" / "dog" are inferred to be "DAW" from context.
- The "rain to fly off the rails" phrase is inferred to be "rein"; the exact wording may differ.
- The demo song/vocal are unidentified; the "pom dicky pom" syllables are his rhythmic demonstration.

**Missing from the transcript**

- All audio examples, the Pro Tools screen, the AR Comp UI, and exact settings — the transcript cannot convey how the ducking sounded beyond his descriptions.
- The identity of the demo song/vocalist.
- This is a standalone Devon Terrell tutorial, not part of the "Second Fundamentals of Mixing" course, the "Mixing with Mike" series, or the other standalone tutorials in this set; it should not be conflated with them.