# Signal Filters

Why does one blood-flow filter preserve a 0.5 Hz oscillation while the other practically removes it? The FIR passband starts at 0.5 Hz. The IIR passband starts at 0.7 Hz. One probe inside that gap tells a different story from a probe at 2 Hz.

Run four fictional experiments in base MATLAB. All inputs are sums of tones in arbitrary units. The filters start from rest, so you can inspect startup, steady-state gain and delay separately.

## Try the smallest comparison

From this folder in MATLAB (tested on R2026b), run

```matlab
r = flowCase;
toneGain(r.raw,r.fir,r.fs,.5,20)
toneGain(r.raw,r.iir,r.fs,.5,20)
```

Expect about 1.00238 and 0.000633. Change both calls to 2 Hz and both ratios approach one.

```matlab
addpath examples
demoSignals
inspectFlow(true)
checkSignals
```

The first demo prints one row per channel. The figure centers only the FIR trace and compares both causal outputs by amplitude. The final command runs the MATLAB checks without opening figures.

| Experiment | Rate (Hz) | Keep / reject probes (Hz) | FIR delay (s) |
|---|---:|---:|---:|
| Single EEG | 200 | 10 / 49.5 | 1.75 |
| Paired EEG | 500 | 12 / 50 | 0.8 |
| Blood-flow velocity | 100 | 2 / 0.1 | 7.5 |
| Vertical ground reaction force | 100 | 1.5 / 16 | 4.5 |

## How it works

Each case builds samples and reads two plain numeric tables. The comparison runs a finite impulse response (FIR) and a cascade of second-order sections (IIR) on identical columns. A normalized FFT measures the last 20 seconds. All cases use new coefficients. The paired EEG FIR is an illustrative design with no corresponding saved FIR specification.

Read the [design targets](docs/Designs.md), [function contracts](docs/API.md), [engineering decisions](docs/Decisions.md) and [diagnosis guide](runbooks/Diagnosis.md). Run `python3 -B designs/verify.py` with NumPy and SciPy for the optional coefficient audit.

The probes test numerical behavior on coherent tones. Real recordings, motion artifacts, patient interpretation, acquisition hardware and streaming latency are outside scope. The designs have unequal transition bands and costs. These examples cannot rank filter families in general.
