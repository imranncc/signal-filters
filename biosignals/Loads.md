# Can a curve predict a missing level?

Run `addpath biosignals`, then `r = loadDemo`, `r.mae` and `checkLoad`. Each cross predicts one omitted trial from the other five. The two end levels require extrapolation.

`loadResponse(levels,trials)` expects at least four distinct double levels in a column. Each corresponding trial occupies one column of a finite double matrix. The summary uses the mean absolute amplitude. Prediction columns are linear and quadratic in that order.

For magnitudes 1, 2, 3, 5, 5, 6 the extra coefficient improves the fit to all six points. Leaving each point out reverses the ranking. Try a second fixture with magnitudes equal to one plus the squared level. The quadratic should win there. The comparison describes just these levels. Closely spaced or very large inputs can make polynomial fitting unstable.

## Decision and evidence

Report both the overall error and the error on interior levels. A model used between measured loads should be judged separately from one asked to extrapolate. Identify the endpoints by load value so shuffling trial columns cannot change the comparison. [Load checks](Load.txt) include both rankings and an exact quadratic control.
