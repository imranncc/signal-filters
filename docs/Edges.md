# Edge probes

Run `addpath examples` and then `edgeProbes` followed by `addpath checks` and `test16`. Rows are EEG, velocity and force. Columns give Hz, FIR gain and IIR gain. The calculation evaluates the transfer functions at a point on the unit circle. It omits startup entirely.

At 50 Hz the EEG design reaches its upper stop edge. At 0.6 Hz the flow FIR is in its passband while its IIR is still transitioning. At the same frequency the force IIR reaches its lower pass edge while its FIR is still transitioning. The 1 dB lower gain limit is about 0.89125. A single point inside a transition cannot certify a full band.

The force FIR gain reaches about 1.03459 at 0.6 Hz. Being outside the passband does not guarantee attenuation. The corresponding velocity IIR gain is about 0.000881. Both results are specific to these coefficients.
