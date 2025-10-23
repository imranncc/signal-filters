function checkLoad
r = loadDemo(false);
x = (0:5)';
sse = @(d) sum((polyval(polyfit(x,r.magnitude,d),x)-r.magnitude).^2);
assert(sse(2)<sse(1) && r.mae(2)>r.mae(1))
assert(max(abs(r.mae-[.39316991410015 .49400187441425]))<1e-10)
% Changing a withheld observation must leave its own predictions unchanged.
altered = r.magnitude;
altered(3) = 20;
other = loadResponse(x,[1;-1]*altered');
assert(max(abs(other.heldOut(3,:)-r.heldOut(3,:)))<1e-10)
assert(max(abs(other.heldOut(4,:)-r.heldOut(4,:)))>1)
q = loadResponse(x,[1;-1]*(1+x.^2)');
assert(q.mae(2)<1e-10 && q.mae(1)>1)
idx = [4 1 5 6 2 3];
v = loadResponse(x(idx),[1;-1]*r.magnitude(idx)');
assert(max(abs(v.interior-r.interior))<1e-10)
assert(max(abs(v.heldOut-r.heldOut(idx,:)),[],'all')<1e-10)
assert(max(abs(r.interior-[.41475487115022 .54100281162137]))<1e-10)
fprintf('Interior MAE %.5f %.5f\n',r.interior)
try
    loadResponse([0;1;1;2],ones(3,4));
    error('Duplicate accepted')
catch e
    assert(strcmp(e.identifier,'load:design'))
end
fprintf('Linear/quadratic SSE %.5f %.5f, held-out MAE %.5f %.5f\n',sse(1),sse(2),r.mae)
end
