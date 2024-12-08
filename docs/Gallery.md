# Five checks worth seeing

All curves are calculated from fictional inputs or the open numerical tables in this example. The dashed orange line carries the second series. Run `python3 -B experiments/audit.py` from the root to recalculate the curves and compare each SVG byte for byte.

## A notch has edges

![EEG gain falls between 49 and 50 Hz and rises outside the stopband](../figures/notch.svg)

The bottom of this plot is clipped. Use the numerical probe before reporting a residual.

## The lower edge depends on the design

![Velocity FIR passes 0.5 Hz while the IIR rises closer to 0.7 Hz](../figures/boundary.svg)

These are the original demo targets. The paired comparison below uses a new common specification.

## Timing after matching the bands

![Matched FIR stays at 4.5 seconds while IIR group delay varies](../figures/delay.svg)

## Startup persists beyond the first cycle

![Force IIR error decays much more slowly than FIR error](../figures/startup.svg)

A −80 dB error relative to one unit corresponds to 0.0001. The curve uses one-second maxima. The MATLAB check uses individual samples.

## Observation time changes resolution

![Four seconds resolve two peaks that merge in one second](../figures/padding.svg)
