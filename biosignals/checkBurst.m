function checkBurst
x = (-1).^(1:501)';
assert(all(burstEnvelope(x,51)==1))
z = conv(abs(x),ones(51,1)/51,'same');
assert(abs(z(1)-26/51)<1e-12)
r = burstDemo(false);
assert(max(abs([r.fast(676) r.slow(676)]-[.68564703248047 .18997463956811]))<1e-10)
assert(max(abs(r.first-[.28 .33]))<1e-12)
assert(abs(diff(r.first)-.05)<1e-12 && r.first(1)<.3 && r.first(2)>.3)
assert(max(abs(r.fast(26:end-25)-r.trailing(51:end)))<1e-12)
fprintf('Threshold crossings %.3f centered, %.3f trailing s\n',r.first)
try
    burstEnvelope(x,50);
    error('Even window accepted')
catch e
    assert(strcmp(e.identifier,'burst:width'))
end
fprintf('Burst edge %.4f vs padded %.4f, short burst %.4f vs %.4f a.u.\n',1,z(1),r.fast(676),r.slow(676))
end
