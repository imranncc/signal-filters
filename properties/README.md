# Discrete system properties

Can a filter depend on earlier samples and still be causal? A two-tap forward average does both. Reverse the second pass and the answer changes. The [filter example](Filter.md) shows the first affected sample.

From the Signal Filters root in MATLAB R2026b, run

```matlab
addpath properties
disp(propertyDemo)
checkPrefix
checkMemoryProbe
checkLinearProbe
checkShiftProbe
checkPropertyDemo
checkFilterContext
```

**Read each true cell as a counterexample.** A false cell means the supplied probes found no violation. All inputs are fictional, finite real double columns. Operators must be deterministic, return one output per input row and start from the same initial conditions on every call.

| Probe | What changes | What stays fixed |
|---|---|---|
| [Causality](Prefix.md) | Future samples | Entire input prefix |
| [Memory](Memory.md) | Context | Current input value |
| [Linearity](Linearity.md) | Order of combining and applying the operator | Input pair and scale |
| [Time invariance](Shift.md) | Order of shifting and applying the operator | Supported interior rows |

Read the [six-system comparison](Matrix.md) for the predicted flags. Compare the [existing two-pass experiment](../biosignals/Passes.md) for a separate endpoint effect. These checks make no claims about hardware timing or unseen signals.
