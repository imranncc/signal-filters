function [t,x,y] = alignFir(r)
% Trim both ends to keep only fully supported centered windows.
d = r.delaySamples;
n = size(r.raw,1);
assert(d==floor(d) && d>=0 && 2*d<n,'signals:delay','Need an integer delay and overlap.')
t = r.time(1+d:n-d);
x = r.raw(1+d:n-d,:);
y = r.fir(1+2*d:n,:);
end
