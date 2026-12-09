# Building a Mix Template from Scratch (Part 1): Tracks, Buses, and Routing

## Metadata

- **Type:** YouTube tutorial video transcript (auto-generated, cleaned)
- **Series:** Standalone template-building tutorial (not part of the "Second Fundamentals of Mixing" course or the "Mixing with Mike" series); explicitly Part 1 of 2, with Part 2 covering plugin selection
- **Speaker:** Mixing instructor, speaking in first person; demos in Pro Tools, deliberately avoiding Pro Tools–specific features (folder tracks/stacks) so the template can be built in any DAW
- **Topic:** Building a flexible, console-style mix template from scratch: placeholder ("bookmark") tracks, instrument buses/subgroups, parallel tracks, group buses, VCA faders, mix bus, print tracks, master faders, effects returns, virtual bus naming, and routing
- **Intended audience:** Mixers of rock/indie bands and modern classical music who want a repeatable, fast, logical template in any DAW
- **Format note:** Long screen-recording walkthrough with naming, color-coding, and routing. The instructor provides a downloadable Pro Tools template (link in description) and invites others to recreate it in Logic, Studio One, Cubase, Reaper, etc. Settings are conceptual rather than audio demos; there is very little "[Music]."

## Summary

The instructor updates his mix template every couple of years; after mixing two albums he found much of his old template unused, so he rebuilds it from scratch in a video designed to work in any DAW. He limits choices deliberately — fewer options means faster work and staying in the creative zone — and builds a console-style layout: audio/placeholder tracks on the left, parallels next to them, group buses and VCA faders in the center ("the sweet spot"), mix bus and print tracks in the center section, and all effects returns on the far right. The template includes no instrument tracks (clients send audio printed from their instrument tracks), so it houses buses, plugins, and routing. He creates **placeholder/bookmark tracks** (mono: drums, bass, guitars, vocals; stereo: acoustic guitar, keys, orchestra) with no input/output, color-coded by instrument group, to hold favorite plugins and to drag imported tracks to the right place. He then builds **instrument buses/subgroups** (drum bus, bass bus, background vocal bus) as gathering points for global processing and gain staging, distinguishing them from **group buses** (bus drums and bass, bus guitars, bus keys, bus orchestra, bus vocals, bus effects), which are named with "bus" first so they're distinguishable by name and color. He creates about 11 **parallel tracks** (kick/snare crush, bass compression, bass distortion as an audio track for a duplicated DI, three vocal parallels — vocal crush, vocal mid, vocal chorus — plus drum distortion/Fatso/kick-snare crush, piano parallels, guitar parallel), prefixing parallels with "=" so searching "=" brings them all up. He adds **VCA faders** (drums, bass, guitars, keys, vocals, orchestra) as gain-staging and solo/mute points, explaining that no audio passes through a VCA — it's a remote control for other faders. The **mix bus** feeds two **print tracks** (audio tracks, corrected from auxiliary tracks) and a **limiter track**, with a pre-fader unity send from the print track through the limiter to a "loud" bus feeding the loud print, so he can print a quieter mix for client feedback and a louder, limited mix in one pass. Two **master faders** are added: a mix trim before the mix bus inserts and the actual master fader after the limiter. He explains **virtual buses** as patch cables (an idea he credits to Puremix), with naming conventions (R for reverb, D for delay, FX for modulation, "=" for parallels) to speed up search, and spare buses for on-the-fly needs. He also adopts Andrew Scheps's bus-numbering idea: buses 1–128 are the producer's/default buses, 129–256 are his own. Routing: mix bus → print bus → print track; print track → limiter send → limiter bus → loud bus → loud print; effects returns route to their group buses (drum effects to bus drums and bass; instrument effects to bus effects; vocal effects to bus vocals); drum bus → bus drums and bass; bass bus → bus drums and bass; BGV bus → bus vocals; parallels to their group buses (drums parallels straight to bus drums and bass to avoid re-compressing on the instrument bus); group buses → mix bus. He checks all inputs/outputs in the mixer view, notes the placeholder tracks need no I/O, and closes by saying the hard work (routing, naming, color-coding, buses) is done and Part 2 will cover choosing plugins for the effects slots and group buses.

## Key Claims

1. He updates his mix template every couple of years; recent albums highlighted parts of his template that no longer work for him, so he's rebuilding from scratch.
2. The template is designed to work in any DAW; he avoids Pro Tools–specific folder tracks/stacks and uses auxiliary sends instead, inviting viewers to convert to folder tracks if their DAW supports them.
3. Limiting choices makes you work faster and stay in the creative zone — a core reason for the template's design.
4. The template covers a band scenario (rock/indie: drums, bass, guitars, keyboards, vocals) plus modern classical/string tracks, and is a mixing template, not a recording template.
5. Templates should include as few tracks as possible and no instrument tracks; he imports what he's sent and routes it through the template's buses.
6. Placeholder/bookmark tracks (no input/output, color-coded by instrument group) hold common plugins and help drag imported tracks into the right place, without committing to specific instrument tracks (kick in, snare top, etc.).
7. Instrument buses/subgroups (drum bus, bass bus, BGV bus) are gathering points for global processing and gain staging; group buses (bus drums and bass, bus guitars, etc.) are the larger global groups, named with "bus" first and color-coded differently.
8. Parallel tracks (prefix "=") provide parallel compression, distortion, and effects, with about 11 parallels covering drums, bass, vocals, guitars, and pianos; the bass distortion is an audio track so a duplicated DI can be blended in.
9. VCA faders (drums, bass, guitars, keys, vocals, orchestra) are gain-staging and solo/mute points; no audio passes through a VCA — it's a remote control for other faders, useful for controlling levels feeding the group buses and their processing.
10. The mix bus feeds two print tracks and a limiter track; a pre-fader unity send from the print track through the limiter to a loud bus lets him print a quieter mix for client feedback and a louder limited mix in one pass.
11. Two master faders: a mix trim before the mix bus inserts (so he can pull the whole mix down before it hits mix bus inserts) and the actual master fader after the limiter; master fader level changes are pre-insert, unlike other faders, so he only puts metering/utility plugins on its inserts.
12. Virtual buses are like patch cables (credit to Puremix); naming conventions (R, D, FX, =) speed up search, and spare buses allow on-the-fly effects/parallels.
13. He adopts Andrew Scheps's approach: buses 1–128 are likely the producer's/default buses; 129–256 are his own, making it easy to see which are his.
14. Effects are kept discrete by instrument group (drums, instruments, vocals) so soloing doesn't reveal the ghost of other instruments; drum effects route to bus drums and bass, instrument effects to bus effects, vocal effects to bus vocals.
15. Routing: mix bus → print bus → print track; print track's pre-fader unity send → limiter bus → loud bus → loud print track; drum bus → bus drums and bass; bass bus → bus drums and bass; BGV bus → bus vocals; parallels to their group buses; group buses → mix bus.

## Glossary

- **Mix template:** A reusable session layout with buses, routing, plugins, naming, and color-coding.
- **Placeholder/bookmark tracks:** Tracks with no input/output used as notepads to hold common plugins and mark where imported tracks go.
- **Instrument buses/subgroups:** Gathering points for multiple tracks (drum bus, bass bus, BGV bus) for global processing and gain staging.
- **Group buses:** Larger global groups (bus drums and bass, bus guitars, bus keys, bus orchestra, bus vocals, bus effects), named with "bus" first.
- **Parallel tracks:** Duplicate processing paths (compression, distortion, effects) blended with the dry signal; prefixed with "=".
- **Parallel compression / distortion:** Heavily compressed or distorted parallel paths blended to taste.
- **VCA fader:** A control fader that adjusts assigned tracks without audio passing through it; a "remote control" for other faders.
- **Gain staging:** Setting levels at multiple points (instrument buses, VCAs, master faders) to avoid overloading processing.
- **Mix bus:** The bus where the whole mix sums; feeds the print tracks.
- **Print track:** An audio track that records the mix; he uses two (regular and loud).
- **Limiter track:** A track that processes the print through a limiter to create the louder mix.
- **Loud bus / loud print:** The bus and print track carrying the limited, louder mix for client feedback.
- **Master fader:** The final output fader; its level change is pre-insert (unlike other faders), so he only puts metering/utility plugins on it.
- **Mix trim master fader:** A master fader assigned to the mix bus, placed before the mix bus inserts, to pull the whole mix down before processing.
- **Virtual buses:** The DAW's internal routing buses, thought of as patch cables connecting gear.
- **Patch cables / patch bay:** The studio analogy for virtual buses — labeled inputs/outputs connecting equipment.
- **Search prefixes:** R = reverb, D = delay, FX = modulation/other effects, = = parallels; used to speed up bus search.
- **Spare buses:** Extra stereo/mono buses created in advance for on-the-fly effects or parallels.
- **Andrew Scheps bus numbering:** Buses 1–128 = producer/default buses; 129–256 = his own buses.
- **Pre-fader send:** A send taken before the fader, so the fader doesn't affect the send level; used at unity for the limiter send.
- **Input/output section (I/O):** The DAW panel where virtual buses are created, named, and assigned.
- **Placeholder color-coding:** Assigning colors to instrument groups (drums blue, bass lilac/purple, guitars green, vocals red, acoustics yellow/mustard, keys orange, orchestra dark purple) for consistency.
- **Auxiliary track:** A track type used for buses, parallels, and effects returns (vs. audio tracks).
- **Folder tracks / stacks:** DAW features he avoids for cross-DAW compatibility.
- **Ghost of other instruments:** Hearing other instruments through shared effects when soloing a vocal; why effects are kept discrete.
- **Puremix:** Credited for the "virtual buses as patch cables" idea.
- **Pro Tools template save:** The DAW's "save as template" feature used at the end.

## 1. Start

- **Why now:** He updates his mix template every couple of years; recent months showed lots of unused stuff, and mixing two albums highlighted where the template no longer works. He could update the existing one but is rebuilding from scratch for the video.
- **Cross-DAW goal:** The template should work regardless of DAW; he avoids Pro Tools–specific folder tracks/stacks and uses auxiliary sends, inviting viewers to convert to folder tracks if their DAW has them.
- **Scope:** A band scenario (rock/indie: drums, bass, guitars, keyboards, vocals) plus modern classical/string tracks; a mixing template, not a recording template.
- **Flexibility:** As few tracks as possible; no instrument tracks — he imports what he's sent and routes it through the template's buses. The template houses buses, plugins, and routing.
- **Part 1 vs. Part 2:** Part 1 = main building, routing, and why he routes the way he does; Part 2 = filling in plugins and methodology, plus tidying names and colors.
- **Limiting choices:** Fewer options = faster work and staying in the creative zone.
- **Download:** A Pro Tools template link in the description; he invites viewers to recreate it in Logic, Studio One, Cubase, Reaper, etc., and email him so he can include those in the download folder.
- **Console-style layout:** Effects returns on the far right, audio tracks on the far left, group buses/print tracks/master fader in the center — so scrolling is easier than having effects punctuate the tracks.
- **Assumptions:** Viewers know their DAW's track creation and routing; the template includes audio tracks, aux tracks, VCA faders, master faders, and virtual buses in the I/O section.
- **Bus naming/search:** He wants tidier bus names that take up less real estate and faster search (e.g., "rev" for reverb, "dly" for delay, streamlined further).

## 2. Start of the Main Template Tutorial

- **Blank session:** Create tracks, name them, color-code them; Pro Tools has "save as template," and other DAWs have similar features.
- **Not used:** MIDI tracks, instrument tracks, folder tracks — clients print audio from their instrument tracks so the sounds are baked in.
- **What's needed:** A mix bus, possibly instrument group buses, and parallel tracks (parallel compression, parallel distortion).
- **Placeholder tracks:** "Track new" → four mono audio tracks, no input, no output (faders grayed out) — like a notepad. Names: drums, bass, guitars, vocals. Then three stereo audio tracks: acoustic guitar, keys, orchestra. These sit at the top of the template.
- **Color-coding:** Drums blue, bass lilac/purple, guitars green, vocals red, acoustics yellow/mustard, keys orange, orchestra dark purple. Benefit: when importing and sorting tracks, the colorful placeholder makes it easy to drag drums to the right place, then highlight the placeholder and imported tracks and double-click to match colors — consistency across sessions without rabbit-holing on "which blue?"

## 3. Instrument Buses or Subgroups

- **Create:** One mono auxiliary input (not an audio track) — a drum bus; auxiliary tracks are gathering points for multiple tracks, with a fader for gain staging (summed tracks can be loud).
- **Instrument buses:** Drum bus, bass bus, background vocal bus — subgroups collecting two or more tracks.
- **Group buses (distinct):** The larger global groups (bus drums and bass, bus guitars, bus keys, bus vocals, bus strings/orchestra). Naming: instrument buses = "drum bus," "bass bus"; group buses = "bus drums and bass," etc., to differentiate. Colors match instrument groups.
- **Create:** One mono aux (bass bus), two stereo auxes (drum bus, background vocals bus). Rationale: BGV bus processes stacks globally with a few plugins instead of per-track; drum bus is a gain-staging and global processing point and gives the option to group bass and drums (rhythm section lock) or keep them separate.
- **Placement/size:** Drum bus at the top; color the drum bus and BGV bus to match; make buses a little smaller than placeholder tracks to distinguish them visually.
- **Note:** Don't worry about routing yet — get all tracks in first.

## 4. Parallel Tracks

- **About 10–11 parallels:** Unused ones are inactive and hidden but available in the track list. Most are stereo; a few mono (two bass parallels — compression and distortion — and three vocal parallels).
- **Bass distortion as an audio track:** He duplicates the bass DI onto it and blends, rather than using an aux send.
- **Create:** Four mono aux tracks (parallel compression kick/snare, parallel bass, parallel vocal crush, vocal mid) plus one mono audio track (bass distortion). Then vocal chorus.
- **Naming convention:** Prefix parallels with "=" so pressing "=" in search brings up all parallels.
- **Vocal parallels:** Vocal crush (straightforward parallel compression), vocal mid (highlights mid frequencies to cut through), vocal chorus (different parallel compression for choruses).
- **More parallels:** Stereo parallel distortion for drums, stereo drum crush, stereo drum parallels — named "Fatso" and "devil st" (for Devil-Loc Deluxe); drum parallels: distortion, Fatso, kick/snare crush.
- **Bass:** The audio track is bass distortion; drag it under the other bass audio tracks (DI, amp) to keep them together.
- **Guitar and piano parallels:** Three stereo auxes — guitar, piano, piano alt (one more pop/mid-focused, one gentler).
- **Count:** 11 parallel tracks.
- **Track type clues (Pro Tools):** Aux tracks show "volume" and a down arrow at the bottom of the fader; audio tracks show a waveform and "dynamic"/"dyn." Input is at the top and output at the bottom of each track.

## 5. Group Buses

- **Center section:** Group bus faders and VCA faders, like a large-format console's center VCAs.
- **Group buses:** Six stereo auxes — bus drums and bass, bus guitars, bus keys, bus orchestra, bus vocals, bus effects. Named with "bus" first, color-coded a different blue; mixed upper/lower case to help locate them.
- **I/O check:** Buses default to Avid 1-2, which doesn't match his system; he changes the default output bus to Monitor LR (his Apollo Twin setup) in the I/O panel so new tracks default correctly.
- **VCA faders:** Six — VCA drums, bass, guitars, keys, vocals, orchestra (drums and bass separate here). VCAs are solo/mute points and another gain-staging point; folder tracks would fix the historical solo/mute issue in Pro Tools, but he still uses VCAs for gain staging.
- **VCA explanation:** No audio passes through a VCA; it uses voltage to control other faders — a remote control for a group of faders. No inserts or sends on a VCA. He assigns the drum audio tracks (not the subgroups or drum bus) to the VCA via a group, so he can adjust all drums with one fader — useful for controlling levels feeding the group buses and their processing.

## 6. Mix Bus and Print Tracks

- **Output of the mix:** The mix bus, then print tracks. He uses a print track (not a non-real-time bounce) for quality control and to hear the whole song from start to finish.
- **Create:** Four stereo auxes? — mix bus, two print tracks, and a limiter track. He later corrects the print tracks to audio tracks.
- **Naming:** Mix bus; print tracks named "print [initials] mix one" and "print [initials] L mix one" (L = loud); limiter track.
- **Purpose:** Print two mixes at once — the same mix, one louder — so the client gets a mix close to commercial level for feedback, alongside references; this helps get the mix approved.
- **Color:** Graduated purple shades.
- **Master faders:** Two stereo master faders — one as a mix trim (before the mix bus), one as the actual master fader (after the limiter). Master fader level changes are pre-insert (unlike other faders, where level is post-insert), so he only puts metering/utility plugins on master fader inserts. The mix trim master fader is assigned to the mix bus virtual bus, so he can pull the whole mix down before it hits the mix bus inserts.

## 7. Effects Return Tracks

- **Discrete effects:** Effects are kept per instrument group — drums, instruments, vocals — so soloing a vocal doesn't reveal the ghost of other instruments through shared reverbs/delays. Guitar reverb on piano is acceptable within the instrument set.
- **Instrument effects:** 12 stereo aux inputs — drum room, drum plate, drum "just in case" reverb, then instrument reverbs: two ambiances, plate, chamber, hall short, hall long, spring (moved under the plate), then delays: slap, short, long. Color-coded; drum effects a slightly different blue.
- **Ordering logic:** Reverbs ordered by size — ambiances (small rooms) first, then plate (a box), chamber (small room), halls (concert hall); spring is a small box, moved under the plate. He verbalizes his reasoning, noting it's not set in stone.
- **Modulation:** Two stereo auxes — Spacey delay (Galaxy Space Echo-style delay+reverb) and simple chorus; FX prefix for modulation.
- **Vocal effects:** Two mono auxes for vocal delays (Vox delay mono, mono 2), then about nine or ten stereo auxes — Vox Reverb 1, 2, 3, Vocal Source (a special long reverb for special moments), Vox delay slap, Vox delay short, Vox delay long, Vox delay PP (ping-pong/modulated stereo delay), Vox width (detune/chorus to make the vocal bigger). Prefixed "Vox" for search; generic names so the plugin can change without the name mismatching.
- **Colors:** Vocal effects a different blue from instrument effects.

## 8. Routing All the Tracks

- **I/O section:** The top buses come from his audio interface; the next set is from Andrew Scheps's approach (buses 1–128 for producers/default, 129–256 his own); then his virtual buses.
- **Virtual bus naming:** Reverbs prefixed with lowercase R, delays with D, modulation with FX, parallels with "=" — this gives more room for description and speeds up search. Spare stereo and mono buses at the end for on-the-fly effects/parallels.
- **Patch cables:** Virtual buses are like patch cables (idea credited to Puremix) — the labeled inputs/outputs connecting gear; the master fader is like a volume pot/gain pot for that patch cable.
- **Mix bus routing:** Mix bus input = mix bus; output = print bus; print track input = print bus. The print track outputs to monitoring. The print track also has a pre-fader unity send to the limiter bus; the limiter track input = limiter, output = loud bus; the loud print track input = loud bus. So the mix flows: mix bus → print → (send) limiter → loud → loud print.
- **Print tracks are audio tracks:** He corrects his mistake (created auxes instead of audio tracks). Both print tracks output to monitoring; he monitors through the print track with input monitoring, mutes the loud track and limiter until printing, then unmutes and listens to the loud mix as it prints.
- **Master fader bus:** Change the master fader's bus to Monitor LR.
- **Effects routing:** Drum effects output to bus drums and bass; instrument effects to bus effects (generic group bus since they can be shared across instruments); vocal effects to bus vocals (so muting the vocal group bus mutes the vocal reverbs/delays too).
- **Effect inputs:** Use R/D search to assign inputs (drum room, drum plate, drum 3, ambience 1/2, plate, spring, chamber, hall short/long; delays slap/short/long, Spacey, chorus). He creates a new stereo path "D Spacey" for the Space Echo delay. He changes the default bus to the mix bus so new tracks don't circumvent mix bus processing.
- **Delay sends to reverbs:** Set up sends from delays to reverbs (ambience, plate, spring, hall short), deactivated for speed, copied to other delays; same for vocal delays to vocal reverbs.
- **Drum bus routing:** Drum bus output → bus drums and bass; input = drum bus. Bass bus output → bus drums and bass; input = bass bus. BGV bus output → bus vocals; input = BGV bus.
- **Parallels routing:** First three drum parallels → bus drums and bass; bass compression and distortion → bus drums and bass; guitars → bus guitars; pianos → bus keys; vocal parallels → bus vocals. Rationale: parallels are heavily compressed/distorted and should go straight to the group bus, not be re-compressed on the instrument bus. Set outputs first, then inputs (inputs usually match track names; use "=" search).
- **Bass distortion:** Audio track, no input — a copy of the bass DI is placed on it.
- **Group buses routing:** All group buses output to the mix bus; inputs: bus drums and bass = bus DB (with pre-created separate bus drum and bus bass if needed), bus guitars = bus guitars, bus keys = bus keys, bus orchestra = bus orchestra, bus vocals = bus vocals, bus effects = bus effects (all instrument effects come here).
- **Mixer view check:** Drum bus, placeholder tracks, BGV bus, bass bus in the first group; check all inputs/outputs; center section mix bus → print tracks → limiter → master fader; effects at the end. All good.
- **Wrap:** The main work (inputs/outputs, routing, tracks, color-coding, naming, buses) is done; Part 2 will choose plugins for the effects slots and group buses. Subscribe and click the bell for Part 2; a video link is provided to continue watching.

## Editor's Notes (not from the speaker)

**Transcription fixes**

- "protols" / "protos" / "Protools" → Pro Tools; "de W" / "DW" / "do" / "DAW" → DAW; "qase" → Cubase; "Studio One" retained; "Reaper" retained; "logic" → Logic.
- "bas" / "Bas" / "bass" → bass (standardized); "vocal" / "veral" / "vcle" / "vehicals" / "Vehicles" → vocal(s); "backin vericle" / "backing vehicals" / "background Vehicles" → background vocals (BGV); "Orcs" / "auxilaries" / "auxiliary" → aux/auxiliary (standardized); "feder" / "theader" / "fader" → fader; "game staging" / "gain staging" → gain staging; "root" / "rout" / "routing" → route/routing (standardized, except where "root" is clearly a transcription of "route").
- "sheps" / "Andrew Shep's" / "Andrew ships" → Andrew Scheps; "Pure mix" → Puremix.
- "SE" / "SC" → initials (the instructor's); "mon LR" / "monitor LR" / "monitor left right" → Monitor LR; "Apollo twin" → Apollo Twin; "Avid one two" → Avid 1-2; "fostex one2" → likely a default bus name (unclear); "bus DB" retained.
- "Fatso" retained; "devil lock Deluxe" / "devil St" → Devil-Loc Deluxe / devil st; "Galaxy space Echo" / "Roland space Echo" → Space Echo-style; "HP Source" → HP Sauce (the UK condiment; inferred from context — he says "HP Source here in the UK"); "vocal Source" retained as his track name.
- "two 2 12 to two" not present here; "12 o'clock" not present.
- "Gain staging" and "bus" terminology standardized; "subgroups" retained.
- "the the" / repeated words cleaned where they are transcription artifacts; his verbal repetition retained where it's his speaking style.
- "[Music]" at 25:50 is a brief artifact; the video is otherwise narration/screen work.
- Timestamps, "Search transcript," and "Sync to video time" removed.

**Possible factual/disputed points (speaker's version retained in body)**

- **"Limiting choices makes you work faster":** His philosophy; widely shared but not a universal rule.
- **"No instrument tracks; clients print audio":** His workflow assumption; many mixers do receive instrument tracks or MIDI.
- **"Master fader level is pre-insert":** Correct for Pro Tools master faders (and many DAWs); the exact behavior varies by DAW, and he frames it as Pro Tools behavior.
- **"VCA has no audio passing through it":** Correct for VCA fader design; the control signal adjusts assigned faders.
- **"Buses 1–128 producer/default; 129–256 his own":** Attributed to Andrew Scheps; a workflow convention, not a technical rule.
- **"Virtual buses as patch cables (Puremix)":** An analogy he credits; the concept is widely used.
- **"Print two mixes at once for client feedback":** His workflow; the loud mix being closer to commercial level is a reasonable rationale.
- **"Effects kept discrete to avoid the ghost of other instruments":** A common preference; shared effects are also widely used.
- **"Bass distortion as an audio track with a duplicated DI":** His approach; an aux send would also work.
- **"HP Sauce" reference:** Inferred from "HP Source here in the UK"; the track name "vocal Source" is retained as he says it.

**Inferences made**

- "SE" / "SC" are inferred to be the instructor's initials used in print track names.
- "Fostex one2" is an unclear default bus name; likely a mis-transcription of a monitoring/default bus; flagged, not resolved.
- "HP Source" is inferred to be "HP Sauce," the UK condiment, in his analogy for the "vocal Source" special reverb.
- The "three legendary engineers" from the companion 1073/CL1B video are not relevant here; this is a different video.
- The exact number of aux tracks created at each step is sometimes ambiguous in the transcript (e.g., "four stereo auxiliaries" for the center section); the body reflects his stated counts and corrections.
- "Bus DB" is inferred to be the "bus drums and bass" group bus, based on context.

**Missing from the transcript**

- All screen content: the Pro Tools session, the I/O panel, the color palette, the track layouts, and the downloadable template.
- Audio examples are minimal; this is a routing/layout tutorial, not a listening demo.
- Part 2 (plugins for the effects slots and group buses) is not included.
- The specific DAW shortcuts for other DAWs (Logic, Studio One, Cubase, Reaper) he invites viewers to recreate.
- This is a standalone template-building tutorial, not part of the "Second Fundamentals of Mixing" course, the "Mixing with Mike" series, the Devon Terrell tutorial, the Chris Brown tracking video, or the 1073/CL1B video; it should not be conflated with them.