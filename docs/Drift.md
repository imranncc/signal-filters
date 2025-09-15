# When a fixed notch misses the line

Run `python3 -B experiments/track.py` from the root. This example adds a 0.4 amplitude interferer to a unit 10 Hz sine at 200 samples per second. Its phase accumulates continuously as frequency changes from 50 to 51 Hz at 20 seconds. Both filters run from rest on the same 40-second record.

![The IIR crosses the 0.2 amplitude level six frame steps before the FIR](../figures/drift.svg)

Use a symmetric 128-sample Blackman window, 96 samples of overlap and a 2048-point FFT. The frame lasts 0.64 seconds. The hop is 0.16 seconds. A bin spacing of 0.09765625 Hz describes the interpolated frequency grid. It does not imply that nearby sources can be resolved. Each frame is labeled at its sample midpoint. Incomplete end frames are discarded.

The statistic is the largest one-sided amplitude from 47 through 54 Hz. Divide by the corresponding input statistic and average over frame centers strictly inside 10–18 and 30–38 seconds.

| Filter | Before | After | First center above 0.2 units from 19 s |
|---|---:|---:|---:|
| FIR | 0.0000924 | 0.99655 | 21.7575 s |
| IIR | 0.0004369 | 0.94417 | 20.7975 s |

The gap is six frame steps, or 0.96 seconds. It depends on threshold, window, alignment and transient shape. The frame center precedes availability of its last sample by 0.3175 seconds. Do not read the gap as algorithm latency or group delay. A threshold of two yields no detection.

## Why order matters before a transform

The centering control gives two one-second segments the same 2 Hz tone but different offsets. Subtracting the global mean before taking the first half leaves a mean of −2. Centering that half alone gives zero. After padding, the difference also appears between the original bins. Pick the reference interval before comparing amplitudes.
