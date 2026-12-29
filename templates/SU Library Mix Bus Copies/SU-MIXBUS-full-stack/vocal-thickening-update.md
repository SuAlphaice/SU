# SU - full-stack - Mix Bus vocal thickening update

The existing Studio One 4.6.2 User template now has a pink `Vox Pitched` folder with eight empty mono audio lanes. The new section uses Studio One track controls. The existing channel inserts, sends and routing were preserved.

```text
Vox Pitched 1–8 → Vox Pitched bus (−18 dB to start) → MIX BUS → Main
```

| Lane | Pan | Track delay | Event Tune after copying the vocal |
| --- | --- | ---: | ---: |
| 1 | Hard left | 10 ms | −3 cents |
| 2 | Hard right | 24 ms | +3 cents |
| 3 | Hard left | 24 ms | +6 cents |
| 4 | Hard right | 10 ms | −6 cents |
| 5 | Hard left | 10 ms | −9 cents |
| 6 | Hard right | 24 ms | +9 cents |
| 7 | Hard left | 24 ms | +12 cents |
| 8 | Hard right | 10 ms | −12 cents |

All eight lanes use `Solo` timestretch. Copy the lead event to the same timeline position on each lane, then apply the Tune values in the Event Inspector. Bring the bus up or down while listening with the original vocal and instrumental. Compare the result in stereo and mono.

The installed template reopened under its original chooser name. Studio One displayed the new tracks and bus, and the mixer confirmed the direct output to `MIX BUS`. The archive check confirmed all eight pan and delay values and preserved the original media references. Studio One reported two missing files referenced by the original template. No vocal was auditioned.

The rollback snapshot is stored locally. See the [vocal thickening playbook](../../vocal-thickening-agent.md) for the full procedure.
