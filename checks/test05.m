function test05
x = repmat([2;-1;0;-1],40,1);
r = compareTraces(x,4,[0 1 0],[2 0 0 1 0 0],1,2);
assert(r.time(end)==39.75 && r.delaySamples==1)
assert(max(abs(r.gain.fir-1))<1e-10 && max(abs(r.gain.iir-2))<1e-10)
end
