function checkPass
r = twoPassDemo(false);
assert(max(abs(r.gains-[.5 .25;1 1]),[],'all')<1e-11)
expected = sin(2*pi*15*r.time)*[.5 .25] + sin(2*pi*30*r.time);
assert(max(abs(r.traces(:,2:3)-expected),[],'all')<1e-11)
assert(isequal(r.truncated(:,1),r.extended(:,1)))
% Compare all retained samples to the analytic half of the autocorrelation.
assert(isequal(r.extended(:,2),[zeros(27,1);1;0;-4;0;6]/16))
assert(isequal(r.truncated(:,2),[zeros(27,1);1;0;-2;0;1]/16))
assert(isequal(r.extended(12:20,1),conv([-.25 0 .5 0 -.25]',[-.25 0 .5 0 -.25]')))
fprintf('Final impulse truncated %.4f extended %.4f\n',r.truncated(end,2),r.extended(end,2))
fprintf('15 Hz gains %.3f and %.3f, 30 Hz gains %.3f and %.3f\n',r.gains')
end
