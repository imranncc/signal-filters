function checkPulse
r = pulseDemo(false);
assert(isequal(r.samples,[81 241 401 721 881]'))
assert(abs(r.bpm-75)<1e-10 && abs(60/mean(r.rr)-60)<1e-10)
x = zeros(110,1);
assert(isnan(beatIntervals(x,100).bpm))
x(5) = .6;
assert(isnan(beatIntervals(x,100).bpm))
x([34 64]) = 1;
assert(isequal(beatIntervals(x,100).samples,[34;64]))
% Two equal peaks inside 300 ms keep the earlier event.
y = zeros(150,1);
y([10 39 80]) = 1;
assert(isequal(beatIntervals(y,100).samples,[10;80]))
y(11) = 1;
assert(isequal(beatIntervals(y,100).samples,[39;80]))
y(120) = 3;
spike = beatIntervals(y,100);
assert(isequal(spike.samples,120) && isempty(spike.rr) && isnan(spike.bpm))
assert(max(abs(r.seconds-[.4;1.2;2;3.6;4.4]))<1e-12)
fprintf('Flat top excluded, large spike leaves one accepted peak and no rate\n')
fprintf('Pulse median %.2f vs mean interval rate %.2f bpm\n',r.bpm,60/mean(r.rr))
end
