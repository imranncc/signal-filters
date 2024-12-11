function y = cascade(sos,x)
% Each row carries its own gain. Reject poles on the unit circle.
validateattributes(sos,{'double'},{'2d','ncols',6,'real','finite','nonempty'})
validateattributes(x,{'double'},{'2d','real','finite','nonempty'})
assert(size(x,1)>1,'signals:rows','Samples go down rows.')
y = x;
for k = 1:size(sos,1)
    a = sos(k,4:6);
    assert(a(1)~=0 && all(abs(roots(a))<1),'signals:pole','Unsafe denominator.')
    y = filter(sos(k,1:3),a,y,[],1);
    assert(all(isfinite(y(:))),'signals:overflow','Section overflow.')
end
end
