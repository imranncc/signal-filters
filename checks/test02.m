function test02
x = [1 0;0 1;0 0];
assert(isequal(firTrace([2;3],x),[2 0;3 2;0 3]))
end
