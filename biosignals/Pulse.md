# A missing pulse

What happens to an interval estimate when a pulse goes missing? From the Signal Filters root in base MATLAB R2026b, run

```matlab
addpath biosignals
r = pulseDemo;
[r.bpm 60/mean(r.rr)]
checkPulse
```

Look for five marked peaks, one 1.6 s gap and rates of 75 and 60 bpm. The gap remains in the interval vector. The median describes the typical spacing and can hide a missed event. The mean reflects the gap.

Each example has its own demo and check. Call a demo with `false` to return its values without a figure. All inputs are fictional. Amplitudes use arbitrary units. These examples illustrate numerical choices and have no diagnostic or acquisition function.

## Pulse intervals

`beatIntervals(x,fs)` takes a finite double column and a positive sampling rate in Hz. It ranks strict interior peaks above 40% of the positive maximum, suppresses weaker neighbors closer than 300 ms, then restores time order. Sample one occurs at zero seconds. Fewer than two peaks give NaN. A single peak cannot establish spacing. Flat tops, large outliers and inverted pulses can defeat this simple rule.

## Running checks

Use the check listed with each plot. If a result differs, use `which pulseDemo -all` to check for a shadowed function, then rerun the untouched fixture. Stop on an assertion failure and record the MATLAB version, command and observed value. Close the example figure and use `rmpath biosignals` if you added this path for the demo. No files are written.

## Decision and evidence

A gap stays visible even if the median is unchanged. At separations below 300 ms keep the taller peak, breaking equal-height ties in time order. Exclude flat tops because a strict local maximum has no ambiguous timestamp. This deliberately loses clipped events. A spike three times the normal amplitude can suppress every normal peak under the global threshold. Returning an unavailable rate keeps that failure visible. See [pulse checks](Pulse.txt).
