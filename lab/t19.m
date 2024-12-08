function t19
s = [1 0 0 1 0 0];
a = exportAudit(s,[.01 1],100,2,.01);
assert(isequal(a.matches,2) && abs(a.error(1)-99)<1e-10)
b = exportAudit(s,[2 .5],100,2,1);
assert(numel(b.matches)==3)
c = exportAudit(s,[.01 1],100,2,-.01);
assert(isempty(c.matches))
end
