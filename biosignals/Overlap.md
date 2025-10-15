# Can a pulse train identify its sources?

Run `addpath biosignals`, then `overlapDemo` and `checkOverlap`. Every other fast event coincides with a slow one. A single train that alternates peak heights produces the same samples. A stable interval estimate cannot distinguish the two explanations. The check shifts the slow train by 125 ms to break that equality.

## Decision and evidence

Keep the two simulated components available for comparison and report only the rate observed in their sum. A frequency label would assign a source that the samples alone cannot establish. The exact equality depends on timing and pulse shape. A different mixture would require its own test. See [overlap checks](Overlap.txt).
