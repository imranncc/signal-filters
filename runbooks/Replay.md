# Reproduce the extended checks

Use a fresh copy of the example. Start MATLAB in its root. No signal toolbox or data download is required. Choose an unused temporary output filename for the fictional results.

```matlab
report = reviewSignals;
file = [tempname '.json'];
fid = fopen(file,'w');
assert(fid>=0)
fprintf(fid,'%s',jsonencode(report));
fclose(fid);
disp(file)
```

In the same source root, use Python 3.14 with NumPy 2.5.1 and SciPy 1.18.0. Keep assertions enabled.

```sh
python3 -B designs/verify.py
python3 -B experiments/audit.py
python3 -B experiments/parity.py "/path/to/the/printed/file.json"
```

The MATLAB runner calls 15 base checks and 19 lab checks. The Python audit runs six numerical experiments and regenerates five figures in memory. Parity compares five channel rows and three edge rows to direct complex responses at absolute and relative tolerances of 1e-7. It checks settling within 0.02 seconds and deliberately swaps equal-frequency rows to ensure that the check can fail.

If an SVG differs, check numeric results and library versions before replacing it. Floating point and rounding can change a coordinate. If parity fails, confirm the input clock, prefilter gain and channel ordering. Stop on missing rows, nonfinite results or unsupported exports. Do not increase tolerances to clear an unexplained error. Use only synthetic JSON generated locally.
