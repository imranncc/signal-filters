# Working with samples

Use finite real double matrices with samples down rows and one channel per column. Use a positive integer sample rate in Hz. The case functions take no arguments. Each result contains raw, fir, iir, time in seconds starting at zero, fs, delaySamples and gain. Each gain field (fir or iir) has keep and reject rows in that order.

- `firTrace(b,x)` takes taps in increasing lag order. `cascade(sos,x)` applies rows [b0 b1 b2 a0 a1 a2] in sequence with gain included. Each call resets state.
- `compareTraces(x,fs,b,sos,keep,reject)` requires symmetric taps, at least 40 seconds and a full FIR startup before measurement. Check IIR settling separately.
- `[hz,a,p] = spectrum(x,fs,'half')` returns one-sided amplitudes and radians. Use 'full' for centered two-sided values. A unit cosine away from DC and Nyquist gives two half-height lines in full mode. Phase below amplitude 1e-12 is undefined.
- `toneGain(x,y,fs,hz,seconds)` divides output by input amplitude on the common tail. Choose an integer number of periods. An input amplitude at or below 1e-10 fails. Other off-grid tones can still leak into this bin.
- `transferPhase(x,y,fs,hz)` wraps the 20-second difference to ±π. It cannot recover whole-cycle delay.
- `startup(forceCase)` returns first and last DC ratios in rows, FIR and IIR in columns. `[t,x,y] = alignFir(flowCase)` trims half the odd-length filter span from each side of the input and drops startup from the output.
