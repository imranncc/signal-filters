function test12
r = flowCase;
[t,x,y] = alignFir(r);
assert(t(1)==7.5 && size(x,1)==30500 && numel(y)==numel(t))
r.raw = (1:5)'; r.fir = [0;1;2;3;4]; r.time = r.raw; r.delaySamples = 1;
[~,x,y] = alignFir(r);
assert(isequal(x,y) && isequal(x,[2;3;4]))
end
