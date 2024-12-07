function test06
r = eegCase;
for g = {r.gain.fir,r.gain.iir}
    assert(all(abs(g{1}(1,:)-1)<.12) && all(g{1}(2,:)<.0011))
end
assert(r.fs==200 && r.delaySamples==350)
end
