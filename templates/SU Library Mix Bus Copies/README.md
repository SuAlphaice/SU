# What your Studio One templates show

This review covers the 11 custom templates installed in Studio One 4.6.2, using their saved mixer layouts, inserts, sends, and output routes. The source templates remain in the Studio One user folder. Each link opens a documented, routing-improved copy in this repository.

## Patterns carried into the SU baseline

- Separate lead, doubles, layers, and backing vocals so each role can be balanced independently.
- Use vocal group buses for dry vocal layers, with effect returns available as separate paths.
- Keep time-based effects on dedicated returns; your templates repeatedly use quarter, eighth, half, and sixteenth-note delays, along with rooms, plates, reverbs, wideners, and throws.
- Keep the original insert order and mix character in artist-specific variants. The routing copies below do not remove or reorder those plugins.
- Use a final MIX BUS before Main. Vocal FX returns can feed it directly, bypassing processing on a vocal subgroup; subgroup faders then control the dry vocal stem.

## Installed template reviews and improved copies

- [(Sul!fe)](SU-MIXBUS-sul-fe/README.md)
- [Dollo bills](SU-MIXBUS-dollo-bills/README.md)
- [for you](SU-MIXBUS-for-you/README.md)
- [free_me](SU-MIXBUS-free-me/README.md)
- [full-stack](SU-MIXBUS-full-stack/README.md)
- [Geek up fiji](SU-MIXBUS-geek-up-fiji/README.md)
- [lucki internet rap](SU-MIXBUS-lucki-internet-rap/README.md)
- [lucki](SU-MIXBUS-lucki/README.md)
- [pop Rock](SU-MIXBUS-pop-rock/README.md)
- [THE GREY](SU-MIXBUS-the-grey/README.md)
- [Underground_Yeat](SU-MIXBUS-underground-yeat/README.md)

Each subfolder contains a working `.song`, a `.data` archive, and a `.songtemplate` descriptor. Open the `.song` directly for a one-off session. To register a copy in Studio One's New Song template list, copy its `.data` and matching `.songtemplate` into `%USERPROFILE%\Documents\Studio One\templates\v4`. These repository copies are the routing-improved versions; the installed originals were not edited.

## Observed track and bus names

- **(Sul!fe)**: tracks beat, Record, print , vox 1, vox 2, vox 3, vox 4, layers 1, layers 2, layers 3, layers 4, BVox 1, BVox 2, BVox 3, BVox 4; group buses delay, 1/2 delay, leadvox, LayerVox, BVox, MIX BUS; effect returns reverb, W, rev2.
- **Dollo bills**: tracks beat, Record, print , vox 1, vox 2, vox 3, vox 4, layers 1, layers 2, layers 3, layers 4, BVox 1, BVox 2, BVox 3, BVox 4, vox 5, Record(30), Record 2, Record 3, Record 4; group buses reverb , Wside, Shortdelay, 1/2 delay, X-T, VOX BUS, BEAT, Layer, BVox, Mv Delay, BGVD, MR, BGVR, All Delay, MIX BUS; effect returns Shaperbox, Flanger, all in one, J37, RMSmall, sterowid, PLComp, S1wid, WMain, 1/4 delay, 1/16 delay, 1/8 delay, 1/2 bgv, 1/4 bgv, 1/8 bgv, 1/16 bgv, bgvPlate, Reveb bgv, Png-png bgv, RMM, RM3, FX 1, h3000.
- **for you**: tracks beat, Record, print , vox 1, vox 2, vox 3, vox 4, layers 1, layers 2, layers 3, layers 4, BVox 1, BVox 2, BVox 3, BVox 4, vox 5, vox 6, vox 7, vox 8, vox 9, vox 10, vox 11, vox 12, vox 13, vox 13, vox 13, vox 13; group buses reverb , W, delay, 1/2 delay, Voxbus, Hook, layer, vers 2, MIX BUS; effect returns FX 1, FX 2.
- **free_me**: tracks beat, Record, print , vox 1, vox 2, vox 3, vox 4, layers 1, layers 2, layers 3, layers 4, BVox 1, BVox 2, BVox 3, BVox 4, vox 5, Record(30); group buses reverb , W, delay, 1/2 delay, X-T, VOX BUS, BEAT, Bus 1, BCVox, vef2, MIX BUS; effect returns FX 1, FX 2, FX 3, FX 4, FX 5, FX 6, FX 7, FX 8, FX 9.
- **full-stack**: tracks beat, Record, print , vox 1, vox 2, vox 3, vox 4, layers 1, layers 2, layers 3, layers 4, BVox 1, BVox 2, BVox 3, BVox 4, vox 5, Record(30); group buses reverb , W, delay, 1/2 delay, X-T, VOX BUS, BEAT, Bus 1, BCVox, vef2, MIX BUS; effect returns FX 1, FX 2, FX 3, FX 4, Manny_rev, B3605, Solid state, solid state 2, H3000, Road_Saturator, EQ, Doubler.
- **Geek up fiji**: tracks beat, Record, print , vox 1, vox 2, vox 3, vox 4, layers 1, layers 2, layers 3, layers 4, BVox 1, BVox 2, BVox 3, BVox 4, vox 5, Record(30), vox 6, vox 6, vox 6, vox 6, Record 2; group buses reverb , W, delay, 1/2 delay, X-T, VOX BUS, BEAT, Bus 1, BCVox, MIX BUS; effect returns FX 1, FX 2, FX 3, FX 4, FX 5, FX 6, FX 7.
- **lucki internet rap**: tracks beat, Record, print , vox 1, vox 2, vox 3, vox 4, layers 1, layers 2, layers 3, layers 4, BVox 1, BVox 2, BVox 3, BVox 4, vox 5, Record(30); group buses reverb , W, delay, 1/2 delay, X-T, VOX BUS, BEAT, Bus 1, BCVox, MIX BUS; effect returns FX 1, FX 2, FX 3, FX 4, FX 5, FX 6, FX 7.
- **lucki**: tracks beat, Record, print , vox 1, vox 2, vox 3, vox 4, layers 1, layers 2, layers 3, layers 4, BVox 1, BVox 2, BVox 3, BVox 4, vox 5, Record(30); group buses reverb , Wside, Shortdelay, 1/2 delay, X-T, VOX BUS, BEAT, Layer, BVox, Mv Delay, BGVD, MR, BGVR, All Delay, MIX BUS; effect returns Shaperbox, Flanger, all in one, J37, RMSmall, sterowid, PLComp, S1wid, WMain, 1/4 delay, 1/16 delay, 1/8 delay, 1/2 bgv, 1/4 bgv, 1/8 bgv, 1/16 bgv, bgvPlate, Reveb bgv, Png-png bgv, RMM, RM3, FX 1, h3000.
- **pop Rock**: tracks beat, Record, print , vox 1, vox 2, vox 3, vox 4, layers 1, layers 2, layers 3, layers 4, BVox 1, BVox 2, BVox 3, BVox 4; group buses reverb , W, delay, 1/2 delay, X-T, VOX BUS, BEAT, MIX BUS; effect returns FX 1, FX 2, FX 3, FX 4, FX 5.
- **THE GREY**: tracks beat, Record, print , vox 1, vox 2, vox 3, vox 4, layers 1, layers 2, layers 3, layers 4, BVox 1, BVox 2, BVox 3, BVox 4, vox 5, Record(30); group buses reverb , Wside, Shortdelay, 1/2 delay, X-T, VOX BUS, BEAT, Layer, BVox, Mv Delay, BGVD, MR, BGVR, All Delay, MIX BUS; effect returns Shaperbox, Flanger, all in one, J37, RMSmall, sterowid, PLComp, S1wid, WMain, 1/4 delay, 1/16 delay, 1/8 delay, 1/2 bgv, 1/4 bgv, 1/8 bgv, 1/16 bgv, bgvPlate, Reveb bgv, Png-png bgv, RMM, RM3, FX 1, h3000.
- **Underground_Yeat**: tracks beat, Record, print , vox 1, vox 2, vox 3, vox 4, layers 1, layers 2, layers 3, layers 4, BVox 1, BVox 2, BVox 3, BVox 4, vox 5, Record(30), Record 2; group buses reverb , W, delay, 1/2 delay, X-T, VOX BUS, BEAT, Bus 1, BCVox, vef2, MIX BUS; effect returns FX 1, FX 2, FX 3, FX 4, FX 5, FX 6, FX 7, FX 8, FX 9, FX 10, FX 11.

## Scope

No audio or vocal takes were included. These changes standardize the output path and document the installed structures; they do not judge the sonic quality of the saved chains or calibrate compressor, EQ, tuning, send, or master-bus settings.
