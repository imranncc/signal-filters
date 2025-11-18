# Filter context

Apply the existing firTrace function with equal two-tap weights. Compare the forward result with a second pass over the reversed first output. At an interior row the second operation averages the previous, current and next samples with weights one quarter, one half and one quarter.

## Try the counterexample

From the repository root in MATLAB run

```matlab
addpath properties
checkFilterContext
```

Replace row six of the ramp with fourteen. The forward average at row five is unchanged. The two-pass output rises from five to seven. Separately, replacing row four with minus two changes the forward average from 4.5 to 1.5.

## Interpretation

This separates past dependence from lookahead. The two-pass operation still respects the tested linear combinations and an interior shift. A live implementation could buffer a future sample and report latency. The existing two-pass demo addresses gain and endpoint truncation separately.

[Observed output](Filter.txt)
