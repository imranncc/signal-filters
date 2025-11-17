# Causality

A system can emit a nonzero value before an impulse without reading the future. Compare two inputs that agree through the cutoff. Any earlier output difference then has a concrete witness.

## Try the counterexample

From the repository root in MATLAB run

```matlab
addpath properties
checkPrefix
```

Adding seven is causal even when a zero input produces seven. A one-row preview reads row four when emitting row three. Reject a pair that already differs inside the prefix.

## Interpretation

The witness records the first one-based row and both outputs. A difference must exceed 1e-12 plus 1e-10 times the larger local magnitude. This tolerance suits the small double-precision examples here. Set it from the noise floor for other applications.

[Observed output](Prefix.txt)
