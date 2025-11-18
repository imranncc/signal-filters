function checkLinearProbe
x = [0;2;-1]; z = [1;3;2];
g = linearProbe(@(u) .1*u,x,z,-2);
s = linearProbe(@(u) u.^2,x,z,-2);
b = linearProbe(@(u) u+3,x,z,-2);
assert(isempty(g.add.row) && isempty(g.scale.row) && isempty(g.zero.row))
assert(isequal([s.add.row s.add.left s.add.right],[2 25 13]))
assert(isequal([s.scale.row s.scale.left s.scale.right],[2 16 -8]) && isempty(s.zero.row))
assert(b.zero.row==1 && b.zero.left==3)
w = firstMismatch([1;1],[1+1e-13;1.001],[1;2]);
assert(w.row==2)
fprintf('Square at row 2 gives 25 vs 13 for addition and 16 vs -8 for scaling. Offset maps zero to 3.\n')
end
