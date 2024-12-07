# Decisions a reviewer can challenge

## Keep the transition bands visible

Matching all edges would isolate the choice of algorithm more closely. It would erase the 0.5 Hz contrast in the velocity experiment. Keep the separate targets and show 0.1, 0.5 and 2 Hz together. A future matched-band study should also specify ripple, cost and delay budgets.

## Separate startup from gain

The force IIR has a pole radius near 0.99933. Its first 20 seconds give a DC ratio near 0.00198. The last 20 give 0.001. Use a 320-second fixture for both bandpasses and 60 seconds for EEG. Shorter inputs cost less but need a new settling check. Forward-backward filtering would change the magnitude response and conceal causal delay.

## Compare spectra on one scale

Raw FFT magnitudes scale with sample count. Normalize by length and double only bins with distinct conjugate partners in the one-sided view. A five-sample sinusoid exposes the odd endpoint error. A four-sample alternating sequence catches doubled Nyquist. Use windowed estimates with coherent-gain correction if the probes cease to be periodic.

## Carry gains inside the section table

A transfer polynomial is compact but sensitive to coefficient rounding at high order. Store separate denominators and embedded gains. A nonunit leading denominator and a second section with gain three expose dropped scaling. A streaming version would need per-channel state and a chunk-boundary equivalence test.

## Make design dependencies optional

Stored tables let MATLAB run without an interactive design session. This adds numerical files to review. Regeneration and independent response checks catch drift. The paired FIR uses a windowed design after a 451-tap equiripple trial failed to converge. Reconsider that choice if a documented paired FIR specification becomes available.
