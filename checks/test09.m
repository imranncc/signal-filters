function test09
r = forceCase;
for g = {r.gain.fir,r.gain.iir}
    assert(all(abs(g{1}(1,:)-1)<.12) && all(g{1}(2,:)<.0011))
end
assert(toneGain(r.raw,r.iir,r.fs,0,20)<.002)
assert(toneGain(r.raw,r.fir,r.fs,3,20)>.99)
end
