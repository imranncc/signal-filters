function t18
h = sectionResponse([0 2 0 2 0 0],100,[0 25 50]);
assert(max(abs(h-[1;-1i;-1]))<1e-12)
assert(abs(sectionResponse([1 0 0 2 -1 0],8,0)-1)<1e-12)
end
