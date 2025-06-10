# Three different spectral questions

## Can the record resolve two tones?

Run `addpath lab` and `resolutionTrial`. Hold the FFT at 1024 points and sample two centered cosines at 64 Hz. Divide the magnitude at 10.25 Hz by the mean at 10 and 10.5 Hz. The one-second ratio is 1.104. It has a hump between the tones. Four seconds gives a valley near zero. Padding interpolates the frequency grid. More observations change the lobe width. These phases and the rectangular window are part of the fixture.

## Which window reveals a weak neighbor?

Run `leakageTrial`. A 10.35 Hz cosine occupies two seconds at 100 Hz. Normalize by the window sum, including after zero padding. The largest amplitude at or above 14 Hz falls from 0.04455 to 0.000768 with a periodic Hann window. The sampled width above half peak increases from 0.60 to 1.05 Hz. Keep a rectangular window for coherent amplitude checks. Reconsider Hann when out-of-band leakage dominates.

## Do I need a bin, a model or a band?

- For integer cycles use toneGain. The shared record must contain the reference tone.
- For known off-grid tones use `fitTones(x,fs,hz)`. The columns model an offset, cosines and sines. Amplitudes use both coefficients. Phase is relative to the first sample. A condition number of one million or greater stops the fit. Inspect the residual before trusting a model with unmeasured interference.
- For mean-square contribution use `bandPower(x,fs,edges)`. It sums squared two-sided amplitudes by absolute frequency. Interior edges belong to the higher band. Nyquist belongs to the last band when it ends there. Units are squared input units, without division by bandwidth.
- Run `meanTrial` before deciding to subtract a baseline. It shows how removing each column mean changes DC alone on the original rectangular DFT grid. Windowing or padding after centering changes the interpretation.
