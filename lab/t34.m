function t34
assert(settling([0;0;1;0],zeros(4,1),10,.1)==.3)
assert(isnan(settling([0;1],[0;0],10,.1)))
r = forceCase;
ref = repmat(r.iir(end-199:end),160,1);
[t,e] = settling(r.iir,ref,r.fs,1e-4);
assert(t>20 && t<300 && max(e(1:100))>.1)
end
