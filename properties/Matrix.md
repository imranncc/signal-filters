# Counterexamples

Run all four probes on the same six operators. Each table entry names a violation. True means that at least one input pair contradicts the property. False only describes the probes run.

## Try the counterexample

From the repository root in MATLAB run

```matlab
addpath properties
checkPropertyDemo
```

The gain has no flags. Offset and square fail linearity. Delay fails memorylessness. Preview fails causality and memorylessness. Alternating gain fails time invariance.

## Interpretation

The matrix uses one shift, one cutoff and a small set of contexts. It deliberately checks both past and future changes at the fixed row. The regression checks all 24 cells and the row order.

[Observed output](Matrix.txt)
