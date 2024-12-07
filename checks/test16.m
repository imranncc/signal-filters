function test16
a = edgeProbes;
assert(all(a(1,2:3)<.001))
assert(a(2,2)>.99 && a(2,3)<.001)
assert(a(3,2)>1.03 && a(3,3)>.89)
end
