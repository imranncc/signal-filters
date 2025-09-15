# How long does a burst last?

Run `addpath biosignals`, then `burstDemo` and `checkBurst`. The carrier changes sign 160 times per second. Averaging its signed samples would hide much of the activity.

`burstEnvelope(x,width)` rectifies a finite double column before taking a centered mean. Use an odd sample count no longer than the input. At 500 Hz, 51 and 251 samples span 100 and 500 ms between their endpoints. These durations describe window support. They do not specify cutoff frequencies.

Compare the two curves at 1.35 s. The longer window includes quiet samples on both sides of the short burst. Near a record boundary the mean uses only available samples. This keeps constant magnitude flat at the cost of higher variance near the ends. Centering also needs future samples.

## Decision and evidence

A centered trace is useful for inspecting a complete trial. For onset timing, compare it with a trailing mean of the same width. The planted burst starts at 0.300 s. The centered curve can cross 0.25 units before that event because it uses future samples. The trailing curve uses only past and current samples. Compare the first crossings in [burst checks](Burst.txt). Their separation is specific to this width and sampling rate.
