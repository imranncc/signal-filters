function test07
r = pairCase;
for g = {r.gain.fir,r.gain.iir}
    assert(all(abs(g{1}(1,:)-1)<.12) && all(g{1}(2,:)<.0011))
end
assert(size(r.raw,2)==2 && r.fs==500)
assert(abs(r.raw(1,2)+.8)<1e-10)
assert(max(abs(r.iir(:,1)-r.iir(:,2)))>.5)
[~,s] = readDesign('pair');
assert(max(abs(cascade(s,r.raw(:,2))-r.iir(:,2)))<1e-10)
end
