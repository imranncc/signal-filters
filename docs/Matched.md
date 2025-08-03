# Matched targets and engineering cost

The velocity comparison changes two factors at once. To isolate the response family more closely, keep the existing 17-section IIR and design a second FIR against its targets. Both use 100 Hz sampling, pass 0.7–10 Hz within 1 dB and reject at or below 0.15 Hz and at or above 11 Hz by at least 60 dB.

A 901-tap equiripple candidate with weights 60, 1, 60 produced a maximum measured stop gain of 0.20607. It failed even though its passband deviation was small. Keep a separate 901-tap Kaiser design with beta 7.5 and midpoint cutoffs 0.425 and 10.5 Hz. Its stop gain is 0.0001933 and maximum absolute pass deviation is 0.00160 dB. The IIR reaches 0.001 and 1 dB. Both meet the same limits on 32,769 grid points plus the four boundaries. The FIR overachieves its targets. This experiment does not optimize order or equalize execution time.

| Measurement | FIR | IIR |
|---|---:|---:|
| Impulse peak, samples | 450 | 15 |
| Half energy reached, samples | 450 | 16 |
| Group delay at 0.8 Hz, seconds | 4.5 | 2.466 |
| Group delay at 5 Hz, seconds | 4.5 | 0.110 |

The IIR energy calculation truncates at 20,000 samples. For phase slope, compare complex responses on either side of the probe, divide the negative angle by the angular frequency interval and repeat at half spacing. A constant time shift aligns the FIR. It cannot align every IIR frequency. Revisit the choice with an explicit latency budget.

## Independent controls

- Rounding the force IIR to two decimal places pushes a pole to the unit-circle boundary within numerical precision. Avoid using a rounded display as coefficient storage. The float32 trial rounds coefficients, then evaluates in double precision.
- For that same filter the maximum complex response error over five probes is 0.768 after truncating its impulse at 1,000 samples. At 40,000 samples it falls below 1e-8.
- The EEG IIR amplitude ratio grows from 0.000436 at 50 Hz to 0.111 at 50.5 Hz. The FIR grows from 0.0000863 to 0.328. Rejecting the nominal line gives little assurance outside the specified band.
