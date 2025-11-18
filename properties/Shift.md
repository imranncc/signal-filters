# Time invariance

An alternating sign repeats after two rows. Testing only that shift misses its dependence on the sample clock. Compare an odd shift too.

## Try the counterexample

From the repository root in MATLAB run

```matlab
addpath properties
checkShiftProbe
```

Shift a ramp right by one. At row two the shifted input meets a negative sign, while the original first output had a positive sign. An ordinary delay agrees for a shift of minus two on rows two through six.

## Interpretation

Positive shifts move right and zero-fill. Compare rows where both the shifted and original neighborhoods fit. The caller supplies a conservative finite radius. An empty intersection is an error. Recursive filters with unbounded support require a different state policy.

[Observed output](Shift.txt)
