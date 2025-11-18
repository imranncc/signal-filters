function checkFilterContext
% Compare two applications of the same two-tap average.
x = (1:10)'; future = x; future(6) = 14;
past = x; past(4) = -2;
forward = @(u) firTrace([.5 .5],u);
both = @(u) flipud(forward(flipud(forward(u))));
a = prefixProbe(forward,x,future,5);
b = prefixProbe(both,x,future,5);
c = memoryProbe(forward,x,past,5);
d = linearProbe(both,x,flipud(x),-2);
e = shiftProbe(both,x,-1,1);
assert(isempty(a.row) && isequal([b.row b.left b.right],[5 5 7]))
assert(isequal([c.row c.left c.right],[5 4.5 1.5]))
assert(isempty([d.add.row;d.zero.row;d.scale.row;e.row]))
fprintf('Forward output at row 5 stays fixed when row 6 changes. Reverse pass changes 5 to 7. Past change moves 4.5 to 1.5.\n')
end
