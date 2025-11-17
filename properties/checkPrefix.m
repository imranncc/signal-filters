function checkPrefix
x = [2;-1;0;3;0]; z = x; z(4) = 8;
a = prefixProbe(@(u) u+7,x,z,3);
b = prefixProbe(@(u) [u(2:end);0],x,z,3);
assert(isempty(a.row) && isequal([b.row b.left b.right],[3 3 8]))
try
    prefixProbe(@(u) u,x,z,4)
    error('Invalid prefix accepted')
catch e
    assert(strcmp(e.identifier,'probe:prefix'))
end
fprintf('Offset has no prefix mismatch. Preview differs at row %d (%g vs %g).\n',b.row,b.left,b.right)
end
