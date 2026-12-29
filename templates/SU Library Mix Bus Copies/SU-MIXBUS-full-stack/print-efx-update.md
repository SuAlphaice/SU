# SU - full-stack - Mix Bus print-efx update

`print-efx` is a stereo bus with six post-fader FX sends and no inserts. It gives you one fader for the signal feeding those effects. Its own output also carries a parallel copy of the vocal signal to `MIX BUS`. Moving the fader changes both the parallel copy and the signal entering the six effects.

```text
Record (−6.0 dB post-fader send) ──┐
                                  ├→ print-efx (−0.8 dB) ───→ MIX BUS → Main
VOX BUS (−7.5 dB pre-fader send) ─┘           └→ six FX returns ──┘
```

| Send | Full-stack return inserts | Level |
| --- | --- | ---: |
| reverb | H-Reverb Stereo, Pro EQ | −26.7 dB |
| W | Doubler2 Stereo, CLA-2A Stereo | −12.5 dB |
| Manny_rev | MannyM Reverb Stereo, CLA-2A Stereo | −25.0 dB |
| delay | H-Delay Mono, Pro EQ, CLA-2A Stereo | −25.8 dB |
| FX 2 | MetaFlanger Stereo | −11.7 dB |
| X-T | X-Trem | −13.8 dB |

The send levels, centered pans and bus level come from the reference song. Full-stack uses its existing versions of the six returns and routes the new bus through `MIX BUS`. `Record` keeps its original output to `MIX BUS`, with the single `print-efx` send taking the place of its five direct FX sends. The `VOX BUS` feed is independent of its fader level. The reference song has a separate `Hook` bus, which is outside this update. `print-efx` is available for mixing and monitoring. Printing to an audio track requires a separate bounce or recording step.

Verified the installed template in Studio One 4.6.2. The mixer displayed the `Record` send, all six sends on the new bus, and its output to `MIX BUS`. The saved routing also confirms the pre-fader feed from `VOX BUS`. The public package preserves the routing and embedded presets and clears the old media references. No audio audition was performed.
