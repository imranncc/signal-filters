# Linearity

Disjoint impulses can hide the cross term when squaring. Use overlapping inputs, a negative scale and a separate zero-input probe. Distinct checks explain why a system failed.

## Try the counterexample

From the repository root in MATLAB run

```matlab
addpath properties
checkLinearProbe
```

At row two, squaring the sum of two and three produces 25. Adding the squares gives 13. Scaling two by minus two before squaring gives 16, while scaling its square gives minus eight.

## Interpretation

A constant offset also fails the zero check. The decimal gain control tolerates rounding. The comparison still detects a difference of 0.001 near unity. A positive result is local to the chosen vectors and scale.

[Observed output](Linearity.txt)
