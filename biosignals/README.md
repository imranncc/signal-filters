# Biosignal plots

From the Signal Filters root in MATLAB R2026b, run

```matlab
addpath biosignals
r = overlapDemo;
r.rates
checkOverlap
```

The components have rates of 120 and 60 bpm. The sum gives 120 bpm, the same rate as a single source with alternating peak heights. The lower panel shows why the two explanations are indistinguishable.

All examples use fictional inputs and arbitrary amplitude units. To skip the figure, pass `false` to a demo. The examples use base MATLAB. The filter example needs the parent project's FIR and spectrum functions.

| Question | Demo | Check and measured result |
|---|---|---|
| [How does a missing peak change the rate?](Pulse.md) | pulseDemo | [checkPulse](Pulse.txt) |
| [Can smoothing anticipate an event?](Bursts.md) | burstDemo | [checkBurst](Burst.txt) |
| [Does a better fit predict unseen levels?](Loads.md) | loadDemo | [checkLoad](Load.txt) |
| [Which axis needs a sign change?](Blinks.md) | blinkDemo | [checkBlink](Blink.txt) |
| [What does a reverse pass discard?](Passes.md) | twoPassDemo | [checkPass](Pass.txt) |
| [Can a mixture identify its sources?](Overlap.md) | overlapDemo | [checkOverlap](Overlap.txt) |

Run the checks after changing a fixture. The reported comparisons apply only to the supplied examples.
