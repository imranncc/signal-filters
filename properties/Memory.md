# Memory

The identity maps different inputs to different complete outputs. That observation alone says nothing about dependence on neighbors. Hold one current value fixed and compare only the corresponding output row.

## Try the counterexample

From the repository root in MATLAB run

```matlab
addpath properties
checkMemoryProbe
```

Both inputs contain four at row three. Changing the preceding sample from one to six leaves identity and square unchanged there. A delay exposes the earlier value.

## Interpretation

The current probe varies the past. A separate future perturbation is needed to expose a preview. A system can depend on context while remaining causal.

[Observed output](Memory.txt)
