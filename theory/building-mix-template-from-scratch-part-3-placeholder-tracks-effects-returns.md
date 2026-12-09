# Building a Mix Template from Scratch (Part 3): Placeholder Tracks and Effects Returns

## Metadata

- **Type:** YouTube tutorial video transcript (auto-generated, cleaned)
- **Series:** Standalone template-building tutorial, final part of a short series (follows Parts 1 and 2); not part of the "Second Fundamentals of Mixing" course or the "Mixing with Mike" series.
- **Speaker:** Mixing instructor, speaking in first person; demos in Pro Tools on his 2025 template
- **Topic:** The remaining template tracks — placeholder tracks (drums, bass, electric and acoustic guitars, keyboards, orchestra, vocals) and effects returns (drum reverbs, instrument ambiances/plates/springs/chambers/halls/delays/chorus, vocal reverbs/delays/width) — with plugin choices, settings, sends, and a route-ordering philosophy
- **Intended audience:** Mixers following the template series; viewers of his Simply Mixing courses; those wanting a fast, choice-limited, record-like workflow
- **Format note:** Long screen-recording walkthrough with plugin-by-plugin settings and A/B descriptions. A giveaway competition is announced mid-video. Plugin names and approximate settings are stated aloud; many values are starting points. No sung content.

## Summary

The final part of the template series covers the **placeholder tracks** — small, flexible tracks that hold plugin chains for quick drag-and-drop onto imported instrument tracks — and the **effects returns**. The instructor's processing philosophy: correct what doesn't sound right first (tone via corrective EQ, using the default Pro-Q 4 and SSL 4K E), then enhance (tape, compression, character EQ, distortion), then re-correct if needed (e.g., a de-esser after a compressor adds sibilance). **Drums:** Softube Tape (two knobs, three tape types) copied across bass, guitars, vocals, acoustics, keys, orchestra as an option (swappable for ATR-102, Studer A800, Slate); Distressor or the SSL 4000E compressor; Little Labs Voice of God (UAD) or Pro Tools Lo-Fi for sub-harmonics on kick (~40 Hz default); Decapitator for click/top; Pro Expander for bleed cleanup (gates for shortening sustain, Pro Tools D3 for gating); sends include a kick sidechain to the bass at unity, drum room (send everything at unity, balance the return), a snare/tom reverb dialed to taste, and a specialist drum 3; parallels (kick/snare and Fatso at unity, Devil-Loc at about −31 because it raises level a lot). **Bass:** an amp/reamp (Reamp, F, B15), the Amek 9099 channel strip (glow/Sheen for harmonics; compressor and limiter off; V gain down to minimize hiss), 1176 blue stripe (attack 3, release 5, 4:1 or 8:1) or CLA-76, Tube-Tech as a gentler option, Pro-MB for low-end evenness (one band around 78 Hz, compressing from ~250 Hz up, denser low end), an Amek DSP EQ for final low control (band pulled to ~25–220 Hz, narrow Q, boost ~1.6K for articulation, 12 dB/oct high-pass), Soothe 2 sidechained to the kick sidechain bus at ~61 Hz to duck the bass under the kick, and the bass parallel left at infinity. **Electric guitars:** Pro-MB (three bands: 100 Hz–1K low-mid, 1K+ harsh transients) as corrective, then Pro-Q 4 low cut, then compression (1176 Rev E at 4:1, −3 dB; LA-3A at −1 to −3 dB as an alternative), then character EQ (Helios 69 Legacy at 2.8K and 10K shelf, 60 Hz circuit switched in; Kramer HLS; Trident A-Range at 250 Hz/10K; UAD 1073 with 220 Hz shelf and 1.6/3.2/4.8 center; Waves Scheps 73 at 220 Hz, 12K, 50/80 Hz high-pass), sends to ambience 1, a second ambience, spring, chamber, hall short, slap/short/long delays, mono delay, and the parallel in the last slot. **Acoustic guitar:** copied Pro-MB, Pro-Q 4, Manley VoxBox (~2 dB), Manley Massive Passive (1.5K and 3.9K shelf for brightness), Black Box saturation, 1073 for final EQ; sends to room ambience, instrument ambience, hall, plate, parallel. **Keyboards:** tape and Pro-MB (three bands), Decapitator or Thermionic Culture Vulture for distortion, rarely compression, then EQ; Brainworx bx_immersion and Soundtoys Tremolator (Fender Vibra, depth from minimum) for movement, the H-Delay 10–15 ms one-side trick for width, Pro Tools stereo width; sends to plate, ambience, hall short, short delay, piano parallels (fed from the same bus). **Orchestra:** PSP OldTimer multiband ("String Theory" preset) rather than Pro-MB, J37 tape preset, Oxford Inflator (100%, warm curve, −3 dB compensation, band-split on the group bus), Fairchild on the group bus, SSL 9000J channel strip, UAD bx_stereo for width, hall short, and a dedicated string reverb if needed. **Vocals:** Studer A800 tape (swapped from the default), Pro-MB with a four-band vocal setup (green for boom, blue for sibilance/spikiness, dynamic rather than static cuts), a de-esser (Pro-DS or the PRS alternative), serial compression (1176 all-buttons-in catching peaks, then LA-2A silver at 3–5 dB, with gray/original as alternatives), Waves C4 (not always), 1073 (110 Hz shelf for chest warmth; Pro-Q 4 70–80 Hz low cut near the multiband) or 1084 (10/16K high shelf, high cut), MicroShift for width, vocal reverbs and discrete delays, and the parallel and chorus parallel in the last two slots. **Effects returns:** Kept discrete by group (drums, instruments, vocals) on the right side of the template, console-style. **Drum rooms:** four or five options ordered by size — Sound City Studios (drums), Ocean Way (UAD, remake mode, hungry), Waves IR1 (Shiny Studio Omni, ~0.5 s), Studio B close (0.75 s), Valhalla Room (longest); choose something similar to the recorded room but bigger. **Drum plates/ambiances:** Lexicon 480L "Bookum" (~245 ms, dark, high cut ~6.5K), Pro Tools D-Verb large ambiance (~747 ms, pre-delay), 480L Music Club (~865 ms, no high cut), a nonlinear 1.2 s option, 480L Fat Plate (~2 s, high cut ~8K), and a new limited-choice Lexicon-style algorithmic reverb (plate or room, four sizes, bass/treble). **Instrument ambiances:** Reverb 1 — Guitar Cab (small, close-mic color), Sound City, Ocean Way (instrument/vocal/string options); Ambiance 2 — a larger Lexicon room (~1.5 s, no pre-delay), a medium hall (~2 s, no filters), BM60 small room (100% wet), EMT 250 (1–3.5 s, modulation); plates — Fat Plate (bright, 2 s), Seventh Heaven (2 s, darker), Abbey Road Plates (acoustic guitar preset, base cut back, 4 s, analog off), another 1073 instance with a silver plate, Seventh Heaven gold plate (darker, 1.8 s), EMT 140 classic dark guitar plate (~2.5 s), BM60 plate; spring — PSP pingy (bright), Softube (darker/vintage), Waves Magma Springs; chamber — Hitsville Chambers (guitar space), Sunset Chamber (~2.15 s), Abbey Road Chambers; halls — short/medium random hall with modulation, another medium random hall (1.79 s), Lexicon medium random hall (~2 s, steep high cut at 3.5K, exaggerated bass), Pro-R 2 "Choir Hall" (2.5 s), Seventh Heaven "Clear Hall" (2.2 s); delays — slap (EP-34 classic slap 148 ms, Bucket Brigade 122 ms, EC-300 16th with saturation), short (Echoplex-style eighth, H-Delay dotted eighth), long (quarter for throws), Spacey (Galaxy tape echo, reverb left/delay right), chorus (Dimension D, fixed doubler, Waves doubler for widening synths). **Vocal reverbs:** Hitsville Reverb Chambers (real space), Valhalla Vintage Verb "vocal chamber" (~3 s, dark), Lexicon 480L plate (2 s, 8.5K high cut, spread/shape for separation), an old plate (1 s, darker), a long ambience (5.5 s), Vox Source (small church, 2.5 s, for automation) and Pro-R 2 (new, maybe with a compressor after or keyed from the vocal). **Vocal delays:** slap (EP-34 16th, Bucket Brigade, EchoBoy Junior, EchoBoy 15 ips tape echo, Galaxy reverb-only slap), short (EchoBoy eighth, EC-300 digital eighth, H-Delay 333 ms ping-pong), long (quarter, EC-300 250 ms option, H-Delay quarter), vocal delay PP (EchoBoy ambient echoes dual, Valhalla Freq Echo, H-Delay eighth ping-pong), two mono delays (telephone and megaphone, quarter notes, for directional throws), and vocal width (Cooper Time Cube, MicroShift style 1, Eventide H910, a two-delay detuned option). All effects have an EQ at the end (low cut 120 Hz, high cut 8K) to clean up buildup on the sides when needed. He closes: these are his 2025 effects, a starting point with options but not too many; he may demonstrate the reverbs/delays on specific instruments in another video if viewers want; a playlist of EQ tutorials is on screen; like and subscribe.

## Key Claims

1. Processing order: correct what doesn't sound right first (tone via corrective EQ), then enhance (tape, compression, character EQ, distortion), then re-correct if needed (e.g., a de-esser after compression adds sibilance).
2. Placeholder tracks keep the template small and flexible by holding plugin chains for quick drag-and-drop onto imported instrument tracks.
3. Tape is the first port of call on most tracks; Softube Tape is chosen for its simple two-knob/three-tape-type interface, and can be swapped for ATR-102, Studer A800, Slate, etc. for color.
4. On drums he uses the Distressor (a popular pro compressor he never used at the BBC) or the SSL 4000E compressor; Little Labs Voice of God (UAD) or Pro Tools Lo-Fi adds sub-harmonics to kick (~40 Hz); Decapitator adds click/top; Pro Expander cleans bleed, with Pro Tools D3 for gating when sustain needs shortening.
5. Drum sends: kick sidechain to bass at unity; drum room with everything sent at unity and the return balanced; a snare/tom reverb dialed to taste; a specialist drum 3; parallels (kick/snare and Fatso at unity, Devil-Loc at ~−31 because it raises level a lot).
6. Bass chain: amp/reamp options (Reamp, F, B15), Amek 9099 channel strip (glow/Sheen for harmonics; compressor and limiter off; V gain down to minimize hiss), 1176 blue stripe (attack 3, release 5, 4:1 or 8:1) or CLA-76, Tube-Tech as a gentler option, Pro-MB for low-end evenness (one band ~78 Hz, compressing from ~250 Hz up), an Amek DSP EQ for final low control (~25–220 Hz band, narrow Q, ~1.6K boost for articulation, 12 dB/oct high-pass), and Soothe 2 sidechained to the kick sidechain bus at ~61 Hz to duck the bass under the kick.
7. Electric guitar chain: Pro-MB (three bands: 100 Hz–1K low-mid, 1K+ harsh transients) corrective, Pro-Q 4 low cut, 1176 Rev E at 4:1/−3 dB or LA-3A at −1 to −3 dB for body/size, then character EQ — Helios 69 Legacy (2.8K, 10K shelf, 60 Hz circuit), Kramer HLS, Trident A-Range (250 Hz/10K), UAD 1073 (220 Hz shelf, 1.6/3.2/4.8 center), Waves Scheps 73 (220 Hz, 12K, 50/80 Hz high-pass).
8. Acoustic guitar chain: Pro-MB, Pro-Q 4, Manley VoxBox (~2 dB), Manley Massive Passive (1.5K and 3.9K shelf for brightness), Black Box saturation, 1073 for final EQ — controlling brightness/spikiness after compression so acoustics cut through electrics without sounding too bright.
9. Keyboards: tape and Pro-MB (three broad bands), Decapitator or Culture Vulture for distortion, rarely compression, then EQ; movement via bx_immersion and Tremolator (Fender Vibra, depth from minimum); H-Delay 10–15 ms one-side delay for width; Pro Tools stereo width.
10. Orchestra: PSP OldTimer multiband "String Theory" preset instead of Pro-MB, J37 tape, Oxford Inflator (100%, warm curve, −3 dB compensation, band-split on the group bus), Fairchild on the group bus, SSL 9000J, UAD bx_stereo, hall short, and a dedicated string reverb if needed.
11. Vocals: Studer A800 tape, Pro-MB with a four-band vocal setup (green for boom, blue for sibilance/spikiness; dynamic rather than static cuts so the vocal doesn't thin out when it doesn't need to), de-esser (Pro-DS or PRS), serial compression (1176 all-buttons-in catching peaks, LA-2A silver at 3–5 dB; gray/original as alternatives), Waves C4 (not always), 1073 (110 Hz shelf for chest warmth; Pro-Q 4 70–80 Hz low cut near the multiband) or 1084 (10/16K high shelf and high cut), MicroShift for width, then discrete reverbs, delays, and the parallel/chorus parallel.
12. Effects are kept discrete by group (drums, instruments, vocals) on the right side, console-style; ambiances, chambers, and halls are kept in the same slot across instrument groups so he always knows where they are, mirroring console auxiliary assignments.
13. For drum rooms, listen to the recorded room and choose something similar but bigger and nicer, so it works with the overheads and far mics; options are ordered by size (Sound City, Ocean Way, IR1 Shiny Studio, Studio B close, Valhalla Room).
14. Mixing "lower-quality"/older reverbs with lush ones creates texture differences and depth; if everything is lush, it smushes together and is harder to place, so variety of reverbs helps expand the sound stage.
15. Every effect has a cleanup EQ at the end (low cut 120 Hz, high cut 8K) that he switches on when he hears buildup on the sides in headphones.
16. These are his 2025 effects — a starting point with options but not too many; he may demonstrate them on specific instruments in another video if viewers want.

## Glossary

- **Placeholder tracks:** Small, flexible tracks holding plugin chains for drag-and-drop onto imported tracks; keep the template small.
- **Correct → enhance → re-correct:** His processing order.
- **Corrective EQ:** Tone fixes at the start, using Pro-Q 4 and the SSL 4K E default insert slots.
- **Enhancing:** Tape, compression, character EQ, distortion, sub-harmonics.
- **Re-correct:** Fixing side effects (e.g., de-esser after compression).
- **Softube Tape:** Simple two-knob, three-tape-type tape plugin; swappable for ATR-102, Studer A800, Slate.
- **Distressor:** Popular compressor he uses on drums; color option vs. the SSL 4000E.
- **SSL 4000E channel compressor:** Often used on drums.
- **Little Labs Voice of God (UAD):** Sub-harmonic plugin for kick and voice; default 40 Hz.
- **Pro Tools Lo-Fi:** Adds low-frequency thump via distortion; also adds level.
- **Decapitator:** Soundtoys distortion; adds top/click; styles auditioned.
- **Pro Expander:** Pro Tools expander for cleaning mic bleed; preferred over gates unless sustain needs shortening.
- **Pro Tools D3:** Gate used when gating is needed.
- **Kick sidechain / kick SC:** A sidechain bus from the kick, set to unity on the drum placeholder, used to duck the bass.
- **Drum room (drum 1):** Room reverb; everything sent at unity, return balanced.
- **Drum 2:** Extra snare/tom reverb (plate or nonlinear), dialed to taste.
- **Drum 3:** Specialist reverb for bridges/breaks, used occasionally.
- **Fatso:** Compressor/saturation parallel; unity send.
- **Devil-Loc:** Dirty compressor parallel; sent at ~−31 because it raises level a lot.
- **Reamp / F / B15:** Bass amp/reamp modeling options.
- **Amek 9099:** Plugin Alliance channel strip; glow/Sheen adds harmonics; compressor and limiter off; V gain down.
- **1176 blue stripe:** Mid-forward 1176 variant; attack 3, release 5, 4:1 or 8:1.
- **CLA-76:** Waves 1176; blue stripe for bass.
- **Tube-Tech:** Gentler bass compressor option.
- **Pro-MB:** FabFilter multiband compressor; bass low-end band ~78 Hz; guitar three bands; vocal four bands.
- **Amek DSP EQ:** Six-band EQ with filters; low band ~25–220 Hz, narrow Q; ~1.6K articulation boost; 12 dB/oct high-pass.
- **Soothe 2:** Resonant-suppression plugin; sidechained to the kick at ~61 Hz to duck the bass.
- **1176 Rev E:** Guitar compressor; 4:1, −3 dB.
- **LA-3A:** Guitar compressor alternative; −1 to −3 dB.
- **Helios 69 Legacy:** Character EQ; 2.8K mid, 10K shelf, 60 Hz circuit switched in for a warm low bump.
- **Kramer HLS:** Waves Helios-style EQ; 60 Hz bump, 2.8K/1.4K, 10K shelf.
- **Trident A-Range:** Character EQ; 250 Hz and 10K boosts.
- **1073 / 1084:** Neve EQ emulations; 220 Hz shelf, 1.6/3.2/4.8 center; 1084 adds 10/16K shelf and high cut.
- **Scheps 73:** Waves 1073-style, dirtier; 220 Hz, 12K, 50/80 Hz high-pass.
- **Manley VoxBox:** Acoustic guitar compressor; ~2 dB.
- **Manley Massive Passive:** Acoustic guitar EQ; 1.5K and 3.9K shelf for brightness.
- **Black Box:** Saturation for acoustic guitar.
- **bx_immersion:** Brainworx movement/immersion plugin for keyboards.
- **Tremolator:** Soundtoys tremolo; Fender Vibra, depth from minimum.
- **H-Delay trick:** Delaying one side 10–15 ms for a wider sound stage.
- **PSP OldTimer multiband:** Orchestra multiband compressor; "String Theory" preset.
- **J37:** Abbey Road tape plugin; strings preset.
- **Oxford Inflator:** Sonnox tape-style saturation; 100%, warm curve, −3 dB compensation, band-split on the group bus.
- **Fairchild:** Orchestra group bus compressor.
- **SSL 9000J:** Channel strip for final orchestral enhancing.
- **bx_stereo:** UAD stereo width for orchestra (different from other groups' wideners).
- **Pro-DS / PRS:** De-essers; PRS as an alternative if Pro-DS isn't working.
- **Serial compression:** 1176 all-buttons-in catching peaks, then LA-2A silver at 3–5 dB.
- **LA-2A silver / gray / original:** UAD LA-2A variants; silver brighter, gray/original alternatives.
- **Waves C4:** Multiband vocal compressor; not always used.
- **MicroShift:** Soundtoys pitch/chorus widener; style 1.
- **Vox Source:** Special long reverb for specific parts, used with automation.
- **Console-style send slots:** Keeping ambiances, chambers, and halls in the same auxiliary slots across instrument groups, like a physical console.
- **Sound City Studios:** Drum room reverb; drums setting, mic changes, compression.
- **Ocean Way:** UAD room reverb; remake mode; not native/hungry.
- **Waves IR1:** Impulse-response reverb; Shiny Studio Omni ~0.5 s.
- **Studio B close:** Room reverb, 0.75 s.
- **Valhalla Room:** Room reverb, longest of the drum rooms; less than a second in the drum room, "back vocal long mix" elsewhere.
- **480L (Lexicon):** Digital reverb; Bookum ~245 ms dark, Music Club ~865 ms, Fat Plate ~2 s, plate ~2 s 8.5K high cut.
- **D-Verb:** Pro Tools stock reverb; large ambiance ~747 ms.
- **Nonlinear reverb:** Artificial space, 1.2 s.
- **Lexicon-style limited-choice reverb:** Plate or room, four sizes, bass/treble; familiar and easy.
- **Seventh Heaven:** LiquidSonics Bricasti-style reverb; 2 s plate, gold plate 1.8 s, clear hall 2.2 s.
- **Abbey Road Plates:** Plate reverb; acoustic guitar preset, base cut back, 4 s, analog off.
- **EMT 140 / EMT 250:** Classic plate and digital reverb; EMT 140 dark guitar plate ~2.5 s; EMT 250 1–3.5 s with modulation.
- **BM60:** New reverb with room and plate functionality.
- **PSP spring / Softube spring / Magma Springs:** Spring reverb options; bright pingy, darker vintage, another color.
- **Hitsville Chambers / Sunset Chamber / Abbey Road Chambers:** Chamber reverb options.
- **Pro-R 2:** FabFilter reverb; Choir Hall 2.5 s; also Vox Source option.
- **EP-34:** Echoplex-style delay; classic slap 148 ms; 16th note.
- **Bucket Brigade:** Analog-style delay; 122 ms.
- **EC-300:** Tape/digital delay; 16th with saturation; digital eighth; 250 ms option.
- **EchoBoy / EchoBoy Junior:** Soundtoys delays; Junior has fewer flavors (Space Echo, Echoplex, Studio tape, Memory Man, lo-fi transmitter); EchoBoy 15 ips tape echo, ambient echoes dual, eighth, quarter.
- **H-Delay:** Waves delay; dotted eighth, 333 ms ping-pong, eighth ping-pong, telephone.
- **Spacey / Galaxy tape echo:** Delay+reverb; reverb left, delay right.
- **Dimension D:** Chorus for instruments; keyboards/synths.
- **Fixed doubler / Waves doubler:** Doubling/widening for instruments/synths.
- **Valhalla Vintage Verb:** Vocal chamber ~3 s dark.
- **Old plate:** 1 s, darker vocal plate.
- **Valhalla Freq Echo:** Free frequency echo; alternative vocal delay PP.
- **Cooper Time Cube:** Vocal width; different delay on each side.
- **Eventide H910:** Vocal width; detuning/pitch shifting.
- **Mono delays:** Telephone and megaphone quarter-note delays; directional, isolated, for throws and filling gaps.
- **Cleanup EQ on effects:** Low cut 120 Hz, high cut 8K at the end of each effect.

## 1. Start

- Welcome to the final video in the short template-building series; it covers the remaining tracks — placeholder tracks and effects returns.
- Placeholder tracks keep the template small and flexible; he'll share the plugins and reasoning.
- If you haven't seen the previous two videos, watch them first for the full workflow and reasons behind the update.
- Giveaway details later: win two of his mixing courses plus runner-up prizes.

## 2. What Are "Placeholder" Tracks?

- Tracks that hold plugin chains for quick drag-and-drop onto imported instrument tracks; they keep the template small and flexible.
- This video covers the 2025 plugins on the placeholder tracks and effects returns.
- Placeholder tracks start with drums.

## 3. Drums Placeholder

- **Processing philosophy:** Correct what doesn't sound right first, then enhance, then re-correct if needed (e.g., enhancing with a compressor may add sibilance, so apply a de-esser afterward). The first corrective move is usually tone, using the default Pro-Q 4 and SSL 4K E insert slots.
- **Enhancing:** Compressors and character EQs; tape on most tracks — Softube Tape for its simple two-knob/three-tape-type interface; copied to bass, guitars, vocals, acoustics, keys, orchestra as an option (swappable for ATR-102, Studer A800, Slate, etc.).
- **Compression:** Distressor (popular with top mixers; he never used one at the BBC) as a color option; SSL 4000E compressor often used.
- **Sub-harmonics:** Little Labs Voice of God (UAD), default open at 40 Hz, for kick and voice; Pro Tools Lo-Fi distortion for low thump (adds level).
- **Distortion:** Decapitator for top/click; audition styles per drum.
- **Bleed cleanup:** Pro Expander for mic bleed (preferred over gates); Pro Tools D3 gate when sustain needs shortening or manipulation.
- **Summary:** Channel strip in the default slots, tape, distortion, low-end harmonics, and cleaning options (expander and gate).
- **Sends:**
  - Kick sidechain to the bass (routing pre-set as "kick sidechain," set to unity).
  - Drum room (drum 1) — send everything at unity to simulate the room, balance the return; drum 1 is always the room.
  - Drum 2 — extra snare/tom reverb (plate or nonlinear), dialed to taste, left at zero/infinity.
  - Drum 3 — specialist application (e.g., bridge), used occasionally.
- **Parallels:** Found with the "=" search; kick/snare at unity; Fatso at unity; Devil-Loc usually low, ~−31, because it raises level a lot.
- **Giveaway (mid-roll):** Win two Simply Mixing courses; enter via description link; runner-up coupon massively discounts courses; closes Sunday 16 February 2025.

## 4. Bass Placeholder

- **Amp/reamp:** Reamp (simple, shows harmonics, tube types; bass tube amp 1), F (dialed to taste), B15.
- **Channel strip:** Plugin Alliance Amek 9099 — glow/Sheen for harmonics on lows; compressor and limiter off (EQ only); V gain down to minimize hiss.
- **Compression:** 1176 blue stripe (mid-forward) — attack 3, release 5, 4:1 or 8:1; CLA-76 blue stripe; Tube-Tech as a gentler option; channel-strip compressor as a flexible option.
- **Multiband:** Pro-MB for low-end evenness — one band ~78 Hz compressing from ~250 Hz up, squishing and bringing up the lows for a denser, more even low end.
- **EQ:** Amek DSP six-band with filters — low band pulled to ~25–220 Hz, narrow Q, pull gain to remove low frequency; 1.6K band for articulation (sweep for the best spot); 12 dB/oct high-pass to fine-tune the low-low stuff against the kick.
- **Soothe 2:** Sidechained to the kick sidechain bus; key input set to kick sidechain; ducks the bass at ~61 Hz under the kick; depth adjustable; "the best one I've heard" for this.
- **Parallel:** Left at infinity; dialed to taste in the mix.
- **Insert slots full:** All slots used — the template's limitation, but plenty there.

## 5. Electric Guitars Placeholder

- **Corrective:** Pro-MB three bands (100 Hz–1K broad low-mid for woofy guitars; 1K+ for harsh transient spikes) — his first corrective move; Pro-Q 4 low cut (nothing drastic).
- **Compression:** 1176 Rev E at 4:1, −3 dB (body and size; especially with distorted guitars); LA-3A (Waves or UAD) at −1 to −3 dB as an alternative — simple peak reduction.
- **Order:** Pro-MB correction, then Pro-Q 4, then compression, then character EQ if more enhancement is needed.
- **Character EQ:**
  - Helios 69 Legacy — 2.8K mid, 10K shelf, 60 Hz circuit switched in for a beautiful warm low bump.
  - Kramer HLS (Waves) — same idea, 60 Hz bump, 2.8K/1.4K, 10K shelf, different sound.
  - Trident A-Range — 250 Hz and 10K boosts; flexible and great on guitars.
  - UAD 1073 — switched on, 220 Hz low shelf, center EQ 1.6 (try 3.2 and 4.8), high shelf (~10–12K); listen and choose.
  - Waves Scheps 73 — dirtier/grittier; 220 Hz, 12K, 50/80 Hz high-pass.
- **Sends:** Ambience 1 (room, small space, lifts them off the page), a second ambience, spring, chamber, hall short (longer dreamier reverb), slap/short/long delays, mono delay, and the parallel in the last slot.

## 6. Acoustic Guitar Placeholder

- Moved before the electric guitars (slightly out of order).
- **Corrective:** Copy the Pro-MB from the electrics (useful for brittle/sharp acoustics), Pro-Q 4 for further correction.
- **Compression:** Manley VoxBox — ~2 dB gain reduction; smooths harshness, retains naturalness and openness.
- **EQ:** Manley Massive Passive — keeps the acoustic natural; 1.5K and 3.9K shelf bands control brightness (boosts look large but aren't in reality).
- **Saturation:** Black Box — more control over brightness/spikiness after compression; use ears, don't take it too far; the penod pulled back smooths brightness.
- **Final EQ:** 1073 for final adjustments if the Massive Passive isn't working; more general.
- **Sends:** Room ambience, general instrument ambience, hall, plate, parallel compressor (copied from guitars); delay not often.

## 7. Keyboards Placeholder

- **Tape and Pro-MB:** Multiband compression is great for troubleshooting and evening out frequencies; three bands cause less trouble than five or six; broad bells rather than many notch cuts — get in the ballpark and pull out with a broad bell; faster and confidence-building.
- **Distortion:** Decapitator (styles with increasing drive, tone controls) or Thermionic Culture Vulture (great on organs, Wurlis, B3s).
- **Compression:** Rarely.
- **EQ:** After distortion.
- **Movement:** Brainworx bx_immersion (default, mix down because it gets swirly); Soundtoys Tremolator (Fender Vibra, depth from minimum, tempo-tracking, increase depth for wobble).
- **Width:** H-Delay trick (delay one side 10–15 ms for a wider sound stage; stock Pro Tools stereo delay); Pro Tools stereo width.
- **Sends:** Plate, ambience, hall short, short delay; piano parallels (both fed from the same bus; use one or the other).

## 8. Orchestra Placeholder

- **Multiband:** PSP OldTimer multiband instead of Pro-MB; "String Theory" preset helps balance stereo string groups.
- **Tape:** J37 preset, another tape option on top of the existing tape.
- **Saturation:** Oxford Inflator (100%, warm curve, back off ~3 dB to compensate, band-split on the group bus).
- **Group bus:** Fairchild for compression; SSL 9000J for final enhancing depending on how the strings are sent (individual or small groups).
- **Width:** UAD bx_stereo (different from the S1 and Stereoizer used on other groups).
- **Sends:** Hall short (go-to); often a dedicated string reverb rather than sharing the hall.
- **Slot consistency:** Ambiances, chambers, and halls kept in the same slots across groups, mirroring console auxiliary assignments (aux 1, 2, 3 going to specific reverbs/processors).

## 9. Vocals Placeholder

- Back to the other view; tape is there (swaps in Studer A800).
- **Multiband:** Pro-MB with a four-band vocal setup — green for boom, blue for sibilance/spikiness; dynamic rather than static cuts so the vocal doesn't thin out when it doesn't need it.
- **De-esser:** Pro-DS (or PRS if too much "th").
- **Serial compression:** 1176 all-buttons-in catching peaks (input dialed, needle flicking), then LA-2A silver (brighter; gray/original alternatives) at 3–5 dB gain reduction in compressed mode.
- **Waves C4:** Basic multiband vocal, master threshold adjusted; not every time but recently used.
- **Character EQ:** 1073 (default bands; 110 Hz shelf for low chest warmth/intimacy; Pro-Q 4 70–80 Hz low cut near the multiband) or 1084 (10/16K high shelf, high cut; switched in).
- **Width:** MicroShift (style 1, micro pitch shift to fatten).
- **Reverbs/delays:** Vocal reverb options; discrete vocal delays (very short slap, eighth, quarter); parallels in the last two slots (basic vocal parallel and chorus parallel) for quick access.

## 10. Effects Return Plugins

- Effects returns are on the far right, console-style: drums, instruments, vocals.
- **Drums — rooms:** Put drums in a room; listen to the recorded rooms and choose something similar but bigger and nicer, so it works with overheads/cymbals/far mics. Options ordered by size: Sound City Studios (drums, mic changes, compression), Ocean Way (UAD, remake mode, not native/hungry), Waves IR1 (Shiny Studio Omni, ~0.5 s), Studio B close (0.75 s), Valhalla Room (longest, less than a second).
- **Drums — plates/ambiances:** Lexicon 480L Bookum (~245 ms, dark, high cut ~6.5K); Pro Tools D-Verb large ambiance (~747 ms, pre-delay, familiar rock sound); 480L Music Club (~865 ms, no high cut); a nonlinear 1.2 s option; 480L Fat Plate (~2 s, high cut ~8K, adds length/sustain and depth); a new limited-choice Lexicon-style algorithmic reverb (plate or room, four sizes, bass/treble — familiar, easy, and a contrast to lush reverbs).
- **Mixing textures:** Mixing lower-quality/older reverbs with lush ones creates differences and depth; if everything is lush it smushes together and is harder to place; variety expands the sound stage.
- **Drum 3:** Longwood room 1.2 s for a bridge/breakdown.
- **Instruments — ambiances:** Reverb 1 — Guitar Cab (small, color around close-mic guitars), Sound City (acoustic guitar/vocal/ensemble options), Ocean Way (instrument/vocal/string options); Ambiance 2 — a larger Lexicon