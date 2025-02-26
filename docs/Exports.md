# What does an SOS export contain?

A section row is [b0 b1 b2 a0 a1 a2]. Evaluate its numerator and denominator at exp(−j2πf/Fs), divide, then multiply the complex responses across rows. The scalar gains before each section and after the last section also multiply. A numerator may already contain its gain.

## Run a calibration

```matlab
addpath lab
s = [1 0 0 1 0 0];
a = exportAudit(s,[.01 1],100,2,.01)
headroom([s;s],[100 .01 1],[1;0])
```

The first example expects a measured complex response of 0.01 at 2 Hz. Only the once-scaled candidate matches. Ignoring the scales gives 1. Applying them twice gives 0.0001. With gains [2 0.5] and target 1 all three choices agree. The data cannot distinguish them. Zero matches also requires investigation. Never infer a gain from a filename or normalize a plot to make the outputs coincide.

## Keep scales at their boundaries

Moving every factor to the output is tempting. In exact arithmetic the external transfer function is unchanged. The second fixture reaches 100 internally while the final peak is only 1. Check headroom before changing a fixed-point design. The probe tracks section outputs only. Internal accumulator range would require a separate implementation model.

Use poleMargin to find the section nearest instability. A nonpositive result blocks filtering. Use rateCheck to see what happens when a 200 Hz design receives 500 Hz samples. The same physical 50 Hz tone then lands at the normalized location of 20 Hz in the design. Stop and recover the actual sampling rate. Changing the axis label cannot correct the samples.
