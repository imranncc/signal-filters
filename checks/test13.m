function test13
x = repmat([-1;0;1;0],20,1);
assert(abs(transferPhase(x,circshift(x,1),4,1)+pi/2)<1e-10)
assert(isnan(transferPhase(x,0*x,4,1)))
end
