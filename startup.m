function ratios = startup(r)
% Absolute mean output relative to the input mean, first and last 20 s.
n = 20*r.fs;
assert(size(r.raw,1)>=2*n,'signals:length','Need two separate windows.')
ratios = zeros(2,2);
assert(size(r.raw,2)==1,'signals:single','Use one channel.')
for k = 1:2
    rows = (1:n)+(k-1)*(size(r.raw,1)-n);
    base = mean(r.raw(rows));
    assert(abs(base)>1e-10,'signals:zero','DC reference required.')
    ratios(k,:) = abs([mean(r.fir(rows)),mean(r.iir(rows))]/base);
end
end
