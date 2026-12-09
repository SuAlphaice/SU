# Fundamentals of Mixing, Lesson 10: Mix Signal Flow and the Three-Tier Mix Structure

## Metadata

- **Type:** Lecture transcript, cleaned and restructured
- **Series:** Fundamentals of Mixing, premix preparation category (continues from Lessons 6-9)
- **Lesson:** 10 (follows Lesson 9, "Session Organization")
- **Speaker:** The course instructor, a professional mixing engineer (first person, "I")
- **Topic:** Organizing the signal flow of a mix into three tiers (individual tracks, stems, mix bus), and setting up stem buses and effects returns in the demo session
- **Audience:** Beginner to intermediate audio engineers and music producers
- **Format note:** The speaker starts with a whiteboard-style drawing, then moves to a live Pro Tools demo using the same disco/dance production as Lessons 8 and 9. The drawing, screen actions, and audio playback are not captured. The speaker complains that the drawing software is slow. Despite the title, the lesson does not cover gain structure in depth. He moves that to a separate video.

## Summary

The speaker introduces a "three-tier mix structure." Tier one is individual audio tracks with their effects returns, where each instrument is processed on its own. Tier two is the stem layer, made of auxiliary returns (buses) that gather related instruments (such as drums and percussion, guitars, keyboards, lead vocals, background vocals, and effects) for glue processing. Tier three is the mix bus, which produces the final stereo mix and takes the final glue processing. He gives each stem its own effects returns so that effects never bleed between stems, which makes printing stems, instrumentals, and a cappellas easy by muting stem returns. In the demo he creates stereo auxiliary stems and effects returns, assigns tracks to them, and sets up show/hide views in Pro Tools. He defers gain structure and send/return gain issues to a later lesson.

## Key Claims

1. A three-tier structure (individual tracks, stems, mix bus) gives three stages of processing: individuality, coordination, and final glue.
2. Tier one handles individual processing: EQ and compression on each instrument, plus effects returns, used to create separation, depth, width, and contrast.
3. Tier two gathers related instruments into stems (usually about three, sometimes up to eight or more), so one compressor or EQ can glue each group.
4. How you group instruments into stems is a big part of the mix.
5. A separate stem for bass usually makes no sense. The speaker puts bass with the drums, guitars, or keyboards depending on its function. He includes bass with the drums in roughly 70% or more of his mixes.
6. Each stem should have its own effects returns, so reverbs and delays on one stem never bleed into another, even if the settings are identical.
7. This setup makes stems, instrumentals, and a cappellas simple to print: mute the stem returns you want to exclude and bounce, instead of muting many individual tracks.
8. Nothing in the organization is permanent, so you can rethink where a track belongs.
9. In a correctly routed session, muting all stems should produce silence.
10. Gain structure, and the gain issues in sends and effects returns, deserve their own lesson.

## Glossary

- **Three-tier mix structure:** The speaker's three-layer processing approach: audio tracks (with effects returns), stems, and mix bus.
- **Tier one (individual layer):** Individual audio tracks and their effects returns. Individual processing happens here.
- **Tier two (stem layer):** Auxiliary returns (buses) that gather groups of instruments for shared processing.
- **Tier three (mix bus):** The final stereo mix, where final glue processing is applied.
- **Stem:** A submix of a group of related instruments with their effects.
- **Auxiliary return (aux, bus channel):** The Pro Tools name for a channel that receives a bus. Other DAWs use other names.
- **Effects return (reverb return):** A channel that carries a reverb or delay fed by sends from tracks.
- **Glue processing:** Compression, EQ, or harmonic processing on a stem or the mix bus that makes the elements sound unified.
- **Printing stems:** Bouncing stems as separate audio files.
- **Instrumental, a cappella version:** Mix versions without vocals, or with vocals only.
- **Solo isolate (solo safe):** A Pro Tools setting that keeps a track from being muted when another track is soloed. The speaker uses it on returns.
- **Track show/hide settings:** Pro Tools feature that stores which tracks are visible.
- **Gain structure:** Level management at each stage of signal flow to avoid overloading processors or the mix bus. The speaker covers it in a later lesson.
- **Mix bus:** See Lesson 9.

## 1. The Three-Tier Mix Structure

**Premise.** The speaker starts from a blank page to explain a three-layer way of processing audio, noting that people have variations of it.

**Tier one: tracks and effects returns.**
- It consists of the audio tracks plus the effects returns associated with them.
- This is where processing happens individually: EQ and compression on the kick drum, plus sends to reverb or effects returns (the name varies by DAW).
- Its tools are effects for separation and depth, EQ and compression for front-back depth, panning for width, level for front-back placement, and frequency balance for up-down placement and contrast.

**Tier two: stems.**
- In Pro Tools these are auxiliary returns, sometimes called bus channels in other applications.
- Tracks are organized into groupings such as drums and percussion, guitars, keyboards, and vocals. He usually separates lead vocal with its effects from background vocals with its effects.
- The number of stems is usually three at the low end. He has had sessions with up to eight, and you can have more.
- **Bass:** Some people create a separate stem for bass, which the speaker says makes no sense. He puts bass with the drums, guitars, or keyboards depending on its function in the track.
- **Purpose:** Processing is not always applied at this level. When it is, a single compressor or EQ can glue the elements of a group together, such as all the drums. Balancing the stems against each other is part of this stage.
- The way you group tracks is a big part of the mix.

**Tier three: mix bus.**
- In a standard mix, tracks always feed the mix bus, so there are two stages. The stem layer adds a third.
- The mix bus gives the final stereo mix. Compression, EQ, harmonic processing, or analog tape here is where the whole mix solidifies.
- **Summary of purpose:** Individuality on tier one, coordination on tier two, and the final product on tier three.

## 2. Effects Per Stem and Printing Stems

**Separate effects for each stem.**
- If he has drum reverbs, they are exclusive to the drums and are not used on the guitars.
- He may use the identical plugin and settings on a guitar track, but it is a duplicate that belongs to the guitar stem.
- A percussion stem with the same room sound as the drums would get a duplicated effect fed from a different bus, so each stem carries its own effects only into itself and the stems never bleed into each other.

**Why.** When you print stems later, you only have to mute the returns of the stems you want to exclude.
- **Instrumental:** Mute the vocal stems (for example two mutes), instead of muting 30 individual background tracks or highlighting and grouping them, where you could miss something. Muting a stem return also mutes the effects returning to that channel. Then bounce the mix.
- **A cappella:** Do the opposite: open the vocal tracks and mute the rhythm instrument stems.
- The speaker says soloing the lead vocal track and its returns and printing it can work too, though the result may or may not differ technically.

## 3. Practical Application: Building the Stems

**Stem plan from the analysis.** Based on the track analysis in Lesson 8, the speaker decides to keep the loops and all basic drums and percussion together in one stem, because they morph into one solid element.
- The kick and a loop work together, and the other parts supplement them and fill out the chorus without becoming predominant, so there is coordination between them.
- **Bass:** Sometimes bass belongs more with the guitars, which is common in rock tracks. But in about 70% or more of his mixes he includes it with the drums, since the pumping, breathing, and coordination at the stem level matter.

**Creating the stems.**
- He creates six stereo auxiliary returns. The buses are cascaded (1 through 11), which he says he does not mind and does not rename yet. Color coding helps.
- He assigns the drum tracks to bus 1 and names it "drum stem."
- He then goes through the effects-type tracks:
  - The kick build may or may not belong with the kick. After listening, he keeps it in the drum stem.
  - The reverse cymbal is also kept with the drums because the two coordinate with the drums.
  - The snare build goes to the drum stem (buses 1 and 2).
  - Remaining effects (riser, fall) go to buses 3 and 4 as a separate effects stem.
  - Guitars and keys are assigned to other stem pairs (the keys to buses 7 and 8).
- He gives reverse elements a slightly different color to show that they coordinate but differ.
- **Nothing is permanent.** The speaker says this is the basic rule of thumb, so you can change a track's stem later.
- **Separate stems for small parts.** Because only a few basic parts exist, he decides to separate some of them anyway, though he says he rarely does this and normally gives people a hard time for it.

**Verification.** He solo-isolates the stems and checks that if he mutes everything, he hears nothing while playing through the track. He cleans up and keeps consistency so he can see what is going on.

## 4. Effects Returns Per Stem

**Creating returns.** He creates 24 stereo auxiliary inputs, starting at bus 15 and running to the end, as a coordinated decision to balance things out. Steps:

- Move five of them next to the drum tracks, before the effects tracks.
- Set them to solo isolate. He has no track color on them. They will be reverb and effects returns specific to each stem, and he can hide them while mixing.
- Create a couple that feed the effects stem.
- Lay out about five for guitars and five for keys. He may not use them all but wants enough (two to four are probably enough).
- Leave roughly the same number for lead vocal and ad libs, which will probably include delay tracks and other effects.
- Create a few more for background vocals. He accidentally creates audio tracks instead of auxiliary inputs at one point.

**Goal.** To organize the session so that when real work starts, he can continue on a creative workflow path. He removes the temporary color coding on the returns and makes sure all of them are routed to their proper stems. He names them later.

## 5. Show/Hide Views

**Pro Tools feature.** The speaker shows how to store track show/hide settings.
- He hides the effects returns and creates a "show effects" and "hide effects" setting, so effects are out of the way when not needed but available when wanted.
- The shortcut to restore previously shown tracks does not work in the demo. He also finds that a marker was created along with the setting.
- He notes that every application is a little different and may or may not have these features.

**Final check.** Make sure the signal flow is good: if you mute all the stems, you should hear nothing.

## Lesson Conclusion

The speaker says he will make a separate video on gain structure. He originally planned to include it here but thinks it is better covered in depth with this song, showing how much it helps the coordination and integration of tracks. The goal is to avoid constantly overdriving or overloading compressors and to avoid "blowing up the mix bus" just by setting basic levels. The effects lessons will also cover signal-flow aspects of sends and effects returns. The speaker says there are important gain-structure elements in sends and returns that many people ignore, and they end up losing something as a result. He wraps up Lesson 10.

## Editor's Notes (not from the speaker)

- Transcription fixes: "mixed signal flow" is mix signal flow, "IND DV" is read as individual, "Protools" is Pro Tools, "box returns" is read as effects returns (or similar), "Ox" and "Oxs" are aux, "Sands and height" is read as sends and (possibly) effects or "sends and returns," "stemmed" means routed to stems, "protols" is Pro Tools, "tax show high" is read as track show/hide, "cor section" is chorus section, and "symbol" is cymbal.
- The title "gain structure" appears in the speaker's lesson title, but the lesson only introduces it. The depth is deferred to a later video.
- The speaker's phrase "I just did one instead of two because I forgot to highlight it" is an interface slip and is not explained further.
- The statement that stems number "usually three at the low end" is his rule of thumb.
- The "70% or more" figure for bass with drums is his estimate, not measured data.
- The statement that the buses are "cascaded (1 through 11)" is read as buses being auto-created in numeric sequence. The numbers (1-11, 15-end) refer to his demo bus assignments and are not a standard.
- It is unclear in the transcript exactly which buses feed which stems. The stated assignments (drums on 1 and 2, effects on 3 and 4, keys on 7 and 8) are as he said them, and guitars' bus numbers are not clear.
- The speaker says he does not normally create stems for small numbers of parts and gives people a hard time for it, but does so anyway here. This is read as a joke.
- The speaker says muting a stem return also mutes its effects. This holds only when the effects for that stem are routed through the same stem, as in his design.
- The playback sections and the demo's lyrics were omitted. The song is not identified.
- The next lesson is described as a separate video on gain structure, but the number and title are not stated.

---

This follows the same structure as Lessons 1-9. Would you like me to merge all ten lessons into one knowledge-base file with a combined glossary, export as Markdown or JSON, or split them into chunks for RAG?