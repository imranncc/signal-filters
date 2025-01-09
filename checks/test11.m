function test11
q = startup(forceCase);
assert(q(1,1)>.001 && q(2,1)<.00005)
assert(q(1,2)>.0019 && abs(q(2,2)-.001)<1e-6)
end
