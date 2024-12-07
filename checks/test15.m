function test15
data = inspectFlow(false);
assert(isequal(data(:,1),[.1;.5;2]) && data(2,2)>.99 && data(2,3)<.001)
assert(all(data(1,2:3)<.001) && all(data(3,2:3)>.99))
end
