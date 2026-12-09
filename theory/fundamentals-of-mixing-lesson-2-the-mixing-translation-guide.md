# Fundamentals of Mixing, Lesson 2: The Mixing Translation Guide

## Metadata

- **Type:** Lecture transcript, cleaned and restructured
- **Series:** Mixing and sound (first series of a larger course)
- **Lesson:** 2 (follows Lesson 1, "Why Is Mixing So Difficult?")
- **Speaker:** The course instructor, a professional mixing engineer (first person, "I")
- **Topic:** The two characteristics that help a mix translate across playback systems: the mid-range frequency zone and density
- **Audience:** Beginner to intermediate audio engineers and music producers
- **Format note:** The speaker calls this a "very rough" guide. The lesson includes an on-screen demo of a spectrum analyzer and spectrogram (iZotope Ozone) that is not captured in the transcript.

## Summary

A mix translates across speaker systems when two things hold. First, every instrument must be represented in a mid-range zone of roughly 400 Hz to 6 kHz, because this is the range that survives on nearly every playback system. Bass and treble are adjustable by listeners and vary widely by system. Second, instruments need well-shaped density, meaning energy that is concentrated but still moving, not just a given amount of energy at a frequency. Density determines how forcefully and solidly a sound is projected from a speaker. Both affect imaging, which is how clearly each instrument can be perceived as separate and how much space is perceived between instruments.

## Key Claims

1. A mid-range zone (about 400 Hz to 6 kHz) translates across most speaker systems, and most mix balances are heard there.
2. Every instrument, including bass and kick, needs some representation in that zone.
3. Bass and treble are the parts of the spectrum that listeners adjust, so they are less reliable than the mid-range.
4. Density (concentrated, moving energy) is different from frequency amount, and a spectrogram shows it while a spectrum analyzer does not.
5. Density is part compression, but crushing everything makes the sound static and defeats the goal.
6. Perceived size in a mix comes from the empty space between instruments, not from the instruments themselves.
7. Instruments that share the same density area compete and must be separated by panning or by shaping their tonal density.

## Glossary

- **Translation:** How well a mix holds up when played on different speaker systems.
- **Frequency spectrum:** The audible range from 20 Hz to 20 kHz.
- **Mid-range zone:** The speaker's term for roughly 400 Hz to 6 kHz (possibly extending lower), where every instrument should be represented.
- **Harmonic series:** The overtones above a note's fundamental. Higher harmonics let low instruments be heard on small speakers.
- **Spectrum analyzer:** A display showing the amount of energy at each frequency (peak or average level). It shows "amount," not density.
- **Spectrogram:** A display showing frequency content over time with brightness. It reveals density characteristics.
- **Density:** How concentrated and forceful the energy in a frequency area is, which affects how solid the sound is perceived to be.
- **Dynamic range:** The difference between the loudest and quietest levels.
- **RMS:** Average energy level, as opposed to peak level.
- **Crossover network:** Circuitry in a speaker that splits the signal between drivers (such as tweeter and woofer) by frequency range.
- **Imaging:** How clearly each sound can be located and perceived as distinct, as if you could "see" it with your eyes closed.
- **Fixed-frequency instruments:** Drums like kick, snare, and toms that are tuned to a specific pitch.
- **Melodic or harmonic instruments:** Bass, guitar, piano, and others whose fundamental frequency changes with the notes played.

## 1. The Mid-Range Frequency Zone

**Setup.** The speaker maps the spectrum from 20 Hz to 20 kHz and says the zone that translates most reliably across speaker systems sits generally, though not entirely, around 400 Hz to about 6 kHz. It could extend somewhat lower.

**Every instrument needs to be present there.** This can seem impossible for low-end instruments like bass, which live in the sub frequencies, but nearly any playback system will cover or extend around this zone.

**How playback systems differ:**

- **Advanced systems:** May reproduce the full 20 Hz to 20 kHz range.
- **Most other systems:** Have limitations. The low end (sub frequencies) is usually the limited part, and the top end is generally easier to reproduce.
- **Laptop speakers and small systems:** Tend to be high-end driven.
- **Large floor-standing systems:** May be low-end driven, since much high-frequency energy gets absorbed.
- **Cars:** Often have low-mid buildup.

**Practical technique.** The speaker suggests filtering your mix bus to this range and listening, to confirm each instrument is balanced there.

**Bass example.** A bass plays fundamentals around 100 to 200 Hz and below, but its attack and upper harmonics resonate roughly in the 600 to 700 Hz range. A small boost there lets the bass be heard when the sub frequencies are missing. Likewise, the attack of a kick drum cuts through even if it is a higher frequency, and a small speaker may reproduce more low end from the snare than from the kick. The kick part still needs to be heard.

**Consistency principle.** You won't get perfect balance on every system. If a system's subs are turned up, you'll get more bass and kick regardless. But that should not suffocate everything else. Each instrument should have a frequency balance in this zone that resembles the full mix, and levels in the zone should be consistent for the mix to translate.

**Why this zone matters.** Listeners and systems adjust the extremes: bass and treble controls work on the lower and upper spectrum, and parametric or graphic EQs often boost lows and highs with a dip in the middle. The mid-range is where mix balances are heard most reliably. If the mix doesn't translate there, instruments disappear on some systems, and the first to vanish on an iPad or iPhone is the bass.

## 2. Density Characteristics

**Amount versus density.** A frequency response graph or spectrum analyzer shows the amount of energy at each frequency, as peak or average levels. The speaker demonstrates this with a spectrum analyzer in iZotope Ozone, which can be set to peak display or a faster, more transient-responsive mode, but it still shows amount, not density.

**Spectrogram.** A spectrogram shows brightness and density characteristics. In the demo, the speaker points out that the top end hollows out and more RMS energy exists in the lower frequencies, and says it reveals the solidity of the imaging in a way a spectrum analyzer doesn't.

**Why density matters (speaker physics):**

- A speaker driver is a cone that creates fluctuations in air pressure.
- An amplified voltage that swings positive and negative runs through a magnetic coil. As the coil's polarity changes, the cone moves out or back.
- Speakers use crossover networks to separate high and low frequencies, sometimes with three or four cutoff points, so each driver works efficiently.
- Drivers project with both movement and intensity.

**Illustration.** Suppose there is high-frequency energy in the 2 to 6 kHz range. If its dynamic range is wide and spread out, it won't be projected from the tweeter as forcefully. If the same amount of energy is compacted, it projects out with more intensity and is perceived as more dense and solid.

**Caveat: density is not just compression.** The speaker says it is partly compression but not entirely. If you crush everything and remove all movement, you get a lot of dense energy that is static. The energy should be dense and also fluctuating and moving. Crushing frequency areas does not produce density on its own. The process is "a lot more complicated," and later lessons cover it.

**Fixed-frequency instruments (kick, snare, toms).** These are tuned to a specific frequency. A well-tuned drum has a resonant characteristic around the fundamental frequency of the heads and shell, with ripples that give a throaty, higher-pitched, or low resonant tone. You can bring out and focus these density characteristics with equalization and compression. Focusing an area depends not only on how you add or compress that area, but on how you treat the information around it.

**Melodic and harmonic instruments (bass, guitar, piano).** These have a tonal character but their fundamental keeps moving. Radical dips in particular frequency areas can make certain notes or elements disappear, so this is harder than treating a drum tuned to one pitch.

## 3. Density and Imaging

**What to listen for.** The speaker asks listeners to notice, in any mix:

- Individuality and separation of the instruments.
- The space between elements.
- Depth (what appears closer or farther back).
- Left-right placement.
- Frequency response variations, and how focused each instrument is.

**Contrast is deliberate.** It is rare for every instrument in a mix to be bright. Usually one or a few are brighter than the rest. Sometimes this comes from the instrument choice, but often it is by design, because contrast creates separation.

**Competing instruments.** If two instruments, such as two guitars, occupy the same density area, they "chew up the same space" in the speakers. Solutions:

1. **Pan them apart.** One left and one right, so they don't interfere. Sometimes this is the best approach.
2. **Shape their tonal density areas.** Needed when panning isn't an option, such as for instruments that usually sit in the center (snare, vocal, and possibly acoustic guitar). They share many frequencies and can step on each other, so each one's density area must be focused so they fit together like puzzle pieces.

**Imaging defined.** Imaging is how clearly you can picture a sound if you close your eyes, almost as if you could see it. It is a little less apparent in headphones than on speakers, but still present. You still want to hear the separation.

**Space creates size.** Perceived size in a mix comes from the emptiness between instruments, not from the instruments themselves. Analogies:

- A packed room feels small, with no room to perceive anything. An empty room feels big, and a couple of objects in it can each be noticed individually.
- A house full of knickknacks and shelves makes it hard to remember or notice any single item.

The speaker adds that this matters especially in an "attention-deficit" world.

## Lesson Conclusion

The speaker says the mid-range frequency zone and density characteristics (and their relationship to imaging) are "the keys to making mixes translate." Imaging leads into the next topic, the 3D sound field, and the speaker says later lessons dig deeper into both.

## Editor's Notes (not from the speaker)

- The transcript says "20 to 20," which means 20 Hz to 20 kHz.
- Transcription fixes: "bases" is basses (and "base" in the bass context is bass), "subf frequencies" is sub frequencies, and "ozone" is the iZotope Ozone plugin.
- The speaker says "Lesson 3" will cover the 3D sound field. This is inferred from "what we're going to be talking about next," and the transcript doesn't state the lesson number.
- The demo portions (spectrum analyzer, spectrogram, and a short music clip) are not in the transcript, so the visual evidence for density is described only by the speaker's narration.
- The EQ "dip in the middle" description refers to the common "smile curve" setting, where bass and treble are boosted and the mids are relatively reduced.

---

I used the same structure as Lesson 1 so the two can be combined into one knowledge base. If you'd like, I can merge both lessons into one file, export as Markdown or JSON, or split them into chunked sections for RAG. Should I do any of those?