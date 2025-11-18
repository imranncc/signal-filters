function checkShiftProbe
x = (1:9)';
delay = @(u) [0;u(1:end-1)];
clock = @(u) (-1).^(0:numel(u)-1)'.*u;
[a,rows] = shiftProbe(delay,x,-2,1);
assert(isempty(a.row) && isequal(rows,(2:6)'))
even = shiftProbe(clock,x,2,0);
odd = shiftProbe(clock,x,1,0);
assert(isempty(even.row) && isequal([odd.row odd.left odd.right],[2 -1 1]))
try
    shiftProbe(delay,x,7,1)
    error('Empty comparison accepted')
catch e
    assert(strcmp(e.identifier,'probe:overlap'))
end
fprintf('Delay agrees on rows 2 through 6. Alternating gain agrees at shift 2 and fails at shift 1 on row 2.\n')
end
