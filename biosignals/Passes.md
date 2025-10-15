# Can delay correction replace a reverse pass?

From the repository root run `addpath biosignals`, `r = twoPassDemo`, `r.gains` and `checkPass`. The rows represent 15 and 30 Hz. Columns compare an aligned single pass with forward and reverse filtering.

The five taps give a gain of sin²(2πf/120). Moving the first output back two samples cancels its delay. Reversing and filtering again squares its gain. At 15 Hz the aligned trace retains half the input amplitude while two passes retain a quarter. At 30 Hz both retain all of it.

The demo uses the parent project's `firTrace` and `spectrum`. It drops eight samples at each end, leaving 464 samples spanning 58 and 116 complete cycles. The test checks phase in the time domain as well as amplitude in the frequency domain. Zero initial state and cropping do not reproduce endpoint padding in other implementations. Reverse filtering requires the complete record.

## Decision and evidence

The lower panel places an impulse at the final sample. Reversing an output cut to the input length loses four samples of the FIR tail. Append four zeros before filtering to retain the complete tail under a zero-extension assumption. Compare that result with an interior impulse, where both methods agree. A real signal need not decay to zero outside the record. [Filter checks](Pass.txt) quantify the boundary effect.
