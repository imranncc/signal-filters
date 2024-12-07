function test01
[f,a,p] = spectrum([3;1;3;1],8,'half');
assert(isequal(f,[0;2;4]) && isequal(a,[2;0;1]) && isnan(p(2)))
[f,a,p] = spectrum(sin(4*pi*(0:4)'/5),5,'half');
assert(f(end)==2 && abs(a(end)-1)<1e-12 && abs(p(end)+pi/2)<1e-12)
[f,a] = spectrum(ones(5,2),5,'full');
assert(isequal(f,(-2:2)') && all(a(3,:)==1))
end
