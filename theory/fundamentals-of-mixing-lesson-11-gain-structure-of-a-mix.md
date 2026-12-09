# Fundamentals of Mixing, Lesson 11: Gain Structure of a Mix

## Metadata

- **Type:** Lecture transcript, cleaned and restructured
- **Series:** Fundamentals of Mixing, premix preparation category (continues from Lessons 6-10)
- **Lesson:** 11 (follows Lesson 10, "Mix Signal Flow and the Three-Tier Mix Structure," which deferred this topic)
- **Speaker:** The course instructor, a professional mixing engineer (first person, "I")
- **Topic:** How to manage gain through the whole signal path: converters and calibration, unity gain, VU-style metering, setting track levels before processing, and why it matters for analog-emulation plugins
- **Audience:** Beginner to intermediate audio engineers and music producers
- **Format note:** Live Pro Tools demo with the same disco/dance production as Lessons 8-10, plus one whiteboard-style drawing of the signal path. Screen actions, meter readings, and audio playback are not captured, and garbled lyric fragments were omitted.

## Summary

The speaker says managing gain structure is one of the most important ways to keep a mix balanced, even though 64-bit DAWs rarely clip internally. The reason is analog-emulation plugins, which are optimized for analog line levels, and the mix bus. He explains the signal path (ADC, DAW, DAC) and calibration standards (such as -12, -18, and -20 dBFS equal to +4 dBu), and unity gain, meaning output level should match input level through each processor so you judge the processing, not the loudness. In the demo he sets a VU-style meter calibrated to -18 on each track's first plugin slot and trims clip gain so average levels sit near the meter's zero (more sustained instruments near -3 to 0, transient instruments lower). He compensates for gain added by EQ and compression, tries to keep faders between 0 and about -30, and checks stem and mix bus levels. He says doing this early makes the rest of the mix simpler.

## Key Claims

1. Gain structure matters even in a 64-bit DAW, because poor levels make later work harder and affect analog-emulation plugins.
2. Analog gear and its emulations are optimized for +4 dBu line level (about 1.23 volts). Feeding them levels far too low or too high changes how they respond, for example forcing too much peak reduction on an LA-2A or adding unpleasant distortion.
3. Converter calibration sets how analog level maps to digital level. Less dynamic music can use -12, and more dynamic music (classical, jazz) can use -20, to leave more headroom. Output calibration is compensated to match so the signal returns at +4.
4. Unity gain is a core principle of mixing: manage processor output so it roughly matches input, so you can judge the processing fairly.
5. Louder sounds better, so an EQ or compressor that adds level can fool you into thinking it improved the sound.
6. A VU meter shows perceived average level, not peaks. Transient instruments (cowbell, clave) read low, and sustained instruments (bass, pads) read near zero.
7. Do not balance every track to zero on the meter, because that removes natural dynamics.
8. A practical rule: keep faders from going above zero or far below about -30. Pushing faders above zero usually means the gain structure upstream is off and you are overloading stems and the mix bus.
9. Setting gain before mixing, ideally as you work on tracks, makes the mix flow more smoothly.

## Glossary

- **Gain structure (gain staging):** Managing signal level at each stage of the signal path.
- **ADC / DAC:** Analog-to-digital and digital-to-analog converters.
- **+4 dBu line level:** Standard professional analog operating level, about 1.23 volts.
- **Calibration standard (-12, -14, -18, -20):** The digital meter level (dBFS) assigned to +4 dBu analog level. Lower values leave more headroom.
- **Unity gain:** Output level equals input level through a stage.
- **Headroom:** Space between normal operating level and clipping.
- **dBFS:** Digital full-scale level, where 0 is the digital maximum.
- **VU meter:** A meter that shows average perceived volume, slow to respond to transient peaks.
- **Peak meter:** A meter that shows instantaneous peak levels.
- **RMS:** Average signal energy, as opposed to peak. See Lesson 2.
- **Clip gain:** Adjusting the level of an audio region or file before plugins, so each track starts at a good level.
- **Gain reduction (GR):** The amount a compressor turns the level down.
- **Makeup gain:** Gain added after compression to restore level.
- **Pre-fader / post-fader metering:** Whether a meter reads before or after the fader.
- **Mix bus, stems:** See Lesson 10.
- **LUFS meter:** A loudness meter that approximates perceived level.
- **Drive function:** A plugin control that adds input saturation and tonal coloration.

## 1. Why Gain Structure Matters

**Premise.** The speaker says managing gain structure is probably one of the most important things for maintaining integrity and balance in a mix. You cannot dismiss it because a DAW has 64-bit processing and never clips. You can work that way, but it makes things more difficult very quickly.

**Starting point: individual tracks.**
- **Live performances:** When recording a vocalist, find the loudest and quietest levels, then leave enough headroom so you never clip the analog-to-digital stage. Once in the computer, you can manage individual words and phrases.
- **Electronic music:** It is programmed, sequenced, and quantized, so a four-on-the-floor kick is the same sample at the same level every time. People often crank the gain to use the full bandwidth.
- **The problem:** It is not that the computer can't handle it. In a 64-bit environment, plugins can exceed levels that would clip the DAC, as long as you bring the gain down before that stage. But plugins differ, and it becomes apparent with analog emulations.

## 2. Analog Levels and Converters

**Analog gear's operating level.** Analog gear is calibrated at +4 dBu line level, about 1.23 volts, and optimized for that level.

**The signal path.** The speaker draws it: analog audio goes through an ADC into the digital realm (DAW), and through a DAC to the speakers.

**Calibration standards.** You may see -20, -18, -14, or -12 standards.
- A basic USB bus-powered interface is pre-calibrated. Higher-end interfaces have calibration points, sometimes a trim pot or software control.
- Calibration is based on how much headroom you want when recording into the ADC.
- **Example:** If the music is not very dynamic, set input so a +4 line level (a 1 kHz sine wave at 1.23 volts) shows at -12 on the peak meter.
- The output (DAC) must be calibrated to the same level. If you raise input level, you lower output level to compensate, so it comes back at +4. This is unity gain.
- **Choosing a standard:** Less dynamic music suits -12 (or -14/-18). More dynamic music such as classical or jazz suits -20. It brings the analog stage down before conversion to allow for musicians' dynamics or an inconsistent vocalist.
- The internal gain structure matters mostly because of analog emulations and managing the mix bus.

## 3. Unity Gain

**Principle.** The speaker says working at unity gain has always applied to mixing and all audio work. In the analog realm, through any gear (EQ, compression), you try to manage output gain so it is close to the original level.
- Many hardware EQs have no output gain control. Analog consoles don't. An SSL compressor has automatic makeup gain, so your only control is the fader.
- Plugins often have output controls, especially compressors. You manage the output so, with gain reduction factored in, you can judge whether the processing is giving you what you want.
- It is easy to be fooled by overall level.

## 4. VU Metering and Setting Track Levels

**Setup.** The speaker puts a VU meter plugin (Klanghelm VUMT, as he describes it) on the first plug-in slot of tracks, calibrated at -18, which he calls a standard way of working. He likes VU meters partly because he does so much analog processing in the box.

**Why levels matter for analog emulations.**
- Analog gear is optimized for +4 line level, whether it is an EQ, compressor, or gate.
- If you feed an LA-2A 20 dB too low, you turn the peak reduction way up and get a different response from what it was designed for.
- If you feed it 20 dB too high, you overload it and add harmonic distortion that may not be pleasing, and you lose control.

**VU behavior.** VU means volume unit. It is weighted to represent perceived volume, not actual level, so it is slow on transients.
- **Transient instruments:** A cowbell or clave has a sharp peak far from its RMS level, so the VU reads low (possibly -5 to -20 at an appropriate level) while it sounds loud.
- **Sustained instruments:** Bass, with a soft initial transient and long sustain, can read near zero. Generally, the more sustaining an instrument, the more the level sits in the -3 to 0 range. It can go slightly above or below.
- **Don't flatten everything.** Allow natural dynamics. Balancing every bit of every performance to zero defeats the purpose and ruins musicality.

**Demo adjustments (all rough, as spoken):**
- Loops: Peak meter already at zero, so he brings the gain down, trying about -6 and then about -10. He explains why not -18: percussion loops still show transient peaks. For another stereo loop, he first backs off and then settles around -3, saying he doesn't need to suffocate the rest because of one peak.
- Bass: It is a very active, funky bass. He watches levels, sets it around zero, and notes that some phrases jump above. In a recording situation compression would normally help.
- Snare, clap, and rim shot: Claps and snares can sit around -6, a snare with body may sit closer to zero (which on analog tape would give some tape compression), and the rim shot reads about -7.
- Tambourine, stick, and hi-hat: Sharper transients. Hi-hat peaks around -12 would not be unusual. The open and closed hi-hats must be balanced against each other, so he trims overall gain and raises one part. He adds that he might later move one to another track.
- Kick: Kick drums can usually sit higher.
- Pads, strings, and synth: Stereo and sustained, so they sit more reasonably. A sampled string part has bow noise "when you know you have a good sample library."
- Vocals: The lead vocal is running at about zero with some peaks over, which he says is okay. He adjusts the background part by a few dB, and notes that one part is also affected by being filtered.

**Pace.** He says not to spend six hours balancing everything. It can be done as you go. The meter has a yellow and red peak indication that acts as a guide for a -18 system. He is pre-preparing levels before mixing, and he says this lets him gain-stage everything else.

## 5. Workflow Notes

- He does many of these changes while analyzing the tracks. For overall level problems he makes overall changes. A single clap sample he lowered by about 9 dB probably should be put on a separate track, and he will likely do that for the mix.
- The waveform does not always reflect level. Look at transient nature: transient-heavy parts show lower on a VU (perhaps -10 to -7 peaks), and sustained parts like hi-hats read closer to -3 to 0. (The transcript has this somewhat jumbled. See Editor's Notes.)
- **Alternative metering.** An LUFS meter can also manage gain, and some DAW meters can show VU-style ballistics or a "digital VU." He can't remember exactly how to set this in his DAW. He is used to VU meters and has an "eye component," so if you don't fully understand, work with it as best you can.
- **Hardware meters.** Almost every analog unit has a VU meter. For example, on an 1176 plugin, people usually leave it showing gain reduction, not input or output. He suggests checking the manual, since the plugin's gain-reduction meter looks VU style but may be a peak scale.

## 6. EQ and Compression: Compensating for Gain

**Demo with the drum stem.** He puts an EQ on the drums, filters, and boosts. With analog-style gear, the tendency is to boost more because of harmonic distortion from driving the input electronics and output transformers. Unlike the original hardware, plugins often add output gain.
- If you don't compensate, you misjudge. He brings the gain down about 3 dB to match. If he leaves the gain, it just sounds louder, which always sounds better, so he can't tell whether the EQ or just volume is helping.
- Louder playback also brings in Fletcher-Munson effects: the low end sounds fuller, the high mids more present, and the highs airier. So on top of the boost you get other effects.
- He then adds a limiter and compression (a mastering preset) and again matches gain, making up for being slightly undercompensated, so he gets a true judgment and preserves the gain structure.

**Fader range rule.** Because he set input gain structure well, he tries to make it a rule that he never has a fader above zero or below about -30.
- **Analog habit:** On analog consoles, the fader scale is not linear. The same physical distance represents different dB amounts at different positions, so the gain changes under your hand, and automation accuracy is lower in the non-linear regions. He says he doesn't do it only for that reason.
- With proper gain staging, he may still pull a clave, hi-hat, or loud cymbal down to around -20 because it fits the mix there.
- Most of his faders in the demo are not above zero. It is not a hard rule, but when he pushes above zero he often finds he is just pushing the mix bus and stems too loud.

## 7. Stem and Mix Bus Gain

- He checks the gain structure through the stems and the mix bus. In a demo with the drums stem on the mix bus, almost all the energy is driven by drums, and he says it's pushing a little but pretty good, and would be fine "if you went into an analog tape at that gain."
- After his bus compression, peak levels are reduced and the VU reading is about the same.
- **Don't obsess.** A couple of elements floating around is fine.
- **Metering position.** Depending on the DAW, meters may be pre-fader or post-fader. In Pro Tools, pre-fader metering is post-processing, so gain added by plugins shows up. Check your application's specifications. If metering is post-fader, it is almost unimportant as long as you don't push faders above zero. He says that is part of why he keeps faders at or below zero.
- **Exceptions.** You may want to drive a distortion plugin or overdrive a piece of gear. But with analog emulations, the gain stages are built in, so you can drive them without extra input gain.

## 8. Drive Controls and Plugin Calibration

**Plugin drive controls.** Waves plugins such as the Sheps 73 (the transcript says "Shep 73"), and Slate plugins, include drive functions that mimic driving a line-level signal into a mic preamp or driving more level into the preamp stage. The Waves version gives tonal coloration without adding the extra gain: a bit more low-end energy, with harmonics shifting up as you go higher, allowing a subtle tonal shift.

**Why pre-staging matters.** The plugin is optimized for the gains used when the original analog gear was tested. Setting the gain structure beforehand maximizes the usability of your analog plugins. Often people's levels are far too low or too high by the time they reach an 1176 or LA-2A, so the plugin behaves as if you were feeding it that much gain, and it is not in its optimal range or efficiency. That subtle thing makes a huge difference over a whole mix.

**Make it part of the workflow.** Even if you record at one level, import a sample, edit, and then adjust the gain to an optimal range, so when you start mixing it is all set. It makes everything more fluid with plugins, which are all calibrated in some way.

**Different calibration levels.** Check specifications. Some Universal Audio gear is calibrated at -12, some at -14, some at -8. The speaker recalls a Kramer tape plugin calibrated at -4 (as he says it), an operating level he used a lot. He says -20 was the standard in the 80s and 90s for many digital recordings.
- **Why he changed:** For rock and pop with less performance dynamics, -18 or -20 gave "no gain here," and he wanted to use more of the bit structure, especially with 16-bit recording. 24-bit was a mid-90s advance in multitrack recording. With 16-bit you want to use every bit, so you calibrate the input-output stage.

## Lesson Conclusion

The speaker says gain structure plays into everything and is why he spent so much time on it. If you grasp it, the rest of the process becomes much simpler. He ends Lesson 11, "Gain Structure of a Mix." He does not name the next lesson.

## Editor's Notes (not from the speaker)

- Transcription fixes: "8 DC" is ADC, "clang Helm" is Klanghelm, "Vu"/"video meters"/"veters" are VU meters, "Protools" is Pro Tools, "game reduction" is gain reduction, "game structure" is gain structure, "bases" and "base" are bass, "la2a" is LA-2A, "cl76" is read as 1176, "Shep 73" is read as Waves Scheps 73, "Kramer tape" is read as Kramer Master Tape (Waves), "r mess" is RMS, "Fletcher mson" is Fletcher-Munson, "Ling at zero" is read as hovering at zero, "bubbles" and similar are not used here, "huge exercise" is as spoken, and "uh 4 standard"/"aus4" is read as +4.
- **Calibration wording.** The speaker says "set your input gain to -12," meaning the calibration point where +4 dBu reads -12 dBFS. He says "minus 12 or a minus 4 standard might be appropriate for less dynamic music," which is read as -12 to -14. "Minus 4" as a Kramer calibration is the speaker's recollection and unverified.
- **-18 versus -20.** He describes -18 as "more or less a standard." Common practice varies by region: -18 dBFS is widely used in the US and the European EBU R68 standard uses -18 as well, while -20 is the SMPTE reference in the US. The speaker's use of -20 for dynamic music is his rule of thumb.
- **Voltage.** +4 dBu is 1.228 volts RMS, which matches his figure.
- **Level jumble.** In the "workflow" section the transcript states that transient parts show lower on the VU and that hi-hats are "more sustaining." Hi-hats are generally transient, so this is likely a slip. In the demo he elsewhere treats hi-hat peaks at about -12 as typical. His general rule (sustained instruments near -3 to 0, transient instruments lower) is clear.
- **64-bit claim.** The speaker's statement that 64-bit plugin architecture can handle levels beyond the DAC stage is a simplification. Many DAWs use 32-bit floating point internally, and some plugins or hardware inserts can clip. His advice to check plugin by plugin is in the transcript.
- **Fader math.** His description of the fader being non-linear (5 dB at one position being the same distance as 10 dB at another) is partly garbled. The general point, that fader travel per dB changes, is clear.
- **Meter details.** The mention of a peak-style VU meter with slow recovery is his aside. His comments on pre-fader metering in Pro Tools are as spoken, and not verified.
- **Misc.** "60b" in "bring it down 60b" is read as -60 dB (a very low waveform level, as he suspects there may be a reason), but is unclear. "Plus three" and similar gain figures are demo values, not recommendations.
- **Playback.** Lyric fragments and music cues were omitted. The song is not identified.
- **Next lesson.** The speaker doesn't state it. Based on Lesson 10, effects and sends may be upcoming, but this is not stated.

---

This follows the same structure as Lessons 1-10. Would you like me to merge all eleven lessons into one knowledge-base file with a combined glossary, export as Markdown or JSON, or split them into chunks for RAG?