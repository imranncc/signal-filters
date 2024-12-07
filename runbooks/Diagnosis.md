# Diagnose a changed result

1. Start in a clean MATLAB session at the source root. Check `which spectrum -all` and `which cascade -all` for path conflicts. Run `checkSignals`.
2. If table loading fails, restore the matching tables from a verified copy. Do not substitute workspace coefficients. Stop on a pole check, nonfinite output or missing reference tone.
3. For a changed gain, capture the case, sample rate, channel, tone and window. Compare `startup(forceCase)` and the velocity probes in the README. Confirm seconds and Hz before adjusting any tolerances.
4. Run the Python audit. If a regenerated table differs, keep it separate and record library versions, section order and worst band values. Restore the last verified source and rerun both suites.
5. For display issues use `inspectFlow(false)` after adding examples. Report the three rows with the rendering error. Attach only synthetic output.
