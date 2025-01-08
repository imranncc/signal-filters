# Filter targets and reproducibility

Edges run left to right in Hz. For EEG read pass, stop, stop, pass. For velocity and force read stop, pass, pass, stop. The dB column lists the low, middle and high band limits. Stop values specify minimum attenuation. Pass values bound absolute deviation from unity in dB.

| Case | Method | Rate | Edges | dB | Size |
|---|---|---:|---|---|---|
| EEG | Equiripple | 200 | 48, 49, 50, 51 | 0.5, 60, 1 | 701 taps |
| EEG | Butterworth | 200 | 48, 49, 50, 51 | 0.5, 60, 1 | 8 sections |
| Pair | Kaiser | 500 | 45, 49, 51, 55 | 0.5, 60, 1 | 801 taps |
| Pair | Butterworth | 500 | 45, 49, 51, 55 | 0.5, 60, 1 | 6 sections |
| Flow | Equiripple | 100 | 0.15, 0.5, 10, 10.3 | 60, 1, 80 | 1501 taps |
| Flow | Chebyshev II | 100 | 0.15, 0.7, 10, 11 | 60, 1, 60 | 17 sections |
| Force | Equiripple | 100 | 0.15, 0.65, 10, 10.5 | 60, 1, 80 | 901 taps |
| Force | Chebyshev II | 100 | 0.5, 0.6, 10, 10.5 | 60, 1, 60 | 24 sections |

Seven sets of targets come from design settings. The paired FIR borrows the paired IIR boundaries and uses midpoint cutoffs of 47 and 53 Hz with Kaiser beta 8. FIR lengths are explicit choices. No minimum-order claim is made. Butterworth designs apply the tighter 0.5 dB bound to both passbands.

Run `python3 -B designs/verify.py` from the root with SciPy 1.18.0 and NumPy. It regenerates each design, compares values (relative tolerance 1e-8, absolute 1e-11), checks IIR poles and tests 65,537 frequencies plus every edge. The dB tolerance is 1e-6. Pass results show maximum absolute deviation. Stop results show maximum signed gain. This sampled grid can miss a narrow peak.

To inspect candidate files separately, run `python3 -B designs/rebuild.py candidate` with an unused directory name. Different numerical libraries can change section order. Compare transfer responses before replacing a table. Keep the reviewed files intact.
