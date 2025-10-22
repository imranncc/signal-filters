function r = loadResponse(levels,trials)
% Each column represents one equally sampled trial.
validateattributes(levels,{'double'},{'column','finite','real','nonempty'})
validateattributes(trials,{'double'},{'2d','finite','real','nonempty'})
n = numel(levels);
assert(n>=4 && numel(unique(levels))==n && size(trials,2)==n, ...
    'load:design','Use at least four distinct levels and one column per level.')
r.magnitude = mean(abs(trials),1)';
r.heldOut = zeros(n,2);
for i = 1:n
    keep = (1:n)'~=i;
    for degree = 1:2
        p = polyfit(levels(keep),r.magnitude(keep),degree);
        r.heldOut(i,degree) = polyval(p,levels(i));
    end
end
% Interior errors exclude the two folds that require extrapolation.
inside = levels>min(levels) & levels<max(levels);
r.interior = mean(abs(r.heldOut(inside,:)-r.magnitude(inside)),1);
r.mae = mean(abs(r.heldOut-r.magnitude),1);
end
