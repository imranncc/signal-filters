function checkMemoryProbe
x = [0;1;4;0]; z = [0;6;4;0];
identity = memoryProbe(@(u) u,x,z,3);
square = memoryProbe(@(u) u.^2,x,z,3);
delay = memoryProbe(@(u) [0;u(1:end-1)],x,z,3);
assert(~isequal(x,z) && isempty(identity.row) && isempty(square.row))
assert(isequal([delay.row delay.left delay.right],[3 1 6]))
fprintf('At row 3 both inputs equal 4. Identity and square agree. Delay returns 1 vs 6.\n')
end
