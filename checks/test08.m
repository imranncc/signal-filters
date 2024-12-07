function test08
r = flowCase;
for g = {r.gain.fir,r.gain.iir}
    assert(all(abs(g{1}(1,:)-1)<.12) && all(g{1}(2,:)<.0011))
end
assert(toneGain(r.raw,r.fir,r.fs,.5,20)>.99)
assert(toneGain(r.raw,r.iir,r.fs,.5,20)<.001)
end
