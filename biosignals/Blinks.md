# Which channel changed sign?

Run `addpath biosignals`, then `blinkDemo` and `checkBlink`. The first panel shows the horizontal trace before and after polarity correction. The second shows a separate vertical trial. Read each panel from its own start.

`blinkAxes(h,v,signH)` expects two real double matrices with increasing seconds and amplitude in adjacent columns. Each trial has at least two rows. Choose +1 to preserve horizontal polarity or −1 to reverse it. The vertical amplitude never changes.

Subtracting each start time discards the absolute offset. It lets unequal trials share an elapsed-time convention without suggesting simultaneous blinks. Use a shared clock and synchronized acquisition before measuring cross-channel delay. No artifact is removed.

## Decision and evidence

Here a positive horizontal deflection is displayed downward to match the vertical convention. The sign belongs to the input convention. Applying −1 twice restores the original direction. Keep source amplitudes unchanged and transform once for display. Preserve uneven sample gaps as recorded. [Blink checks](Blink.txt) cover both mistakes.
