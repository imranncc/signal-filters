function results = propertyDemo
% Each column records a counterexample, never a proof from finite tests.
x = [1;-2;3;1;4;0;-1;2;1];
z = x; z(6) = 5;
past = x; past(4) = -2;
ops = {@(u) 2*u, @(u) u+1, @(u) u.^2, @(u) [0;u(1:end-1)], ...
       @(u) [u(2:end);0], @(u) (-1).^(0:numel(u)-1)'.*u};
names = {'gain','offset','square','delay','preview','alternating'};
found = false(numel(ops),4);
for j=1:numel(ops)
    op = ops{j};
    p = prefixProbe(op,x,z,5);
    m = memoryProbe(op,x,past,5);
    f = memoryProbe(op,x,z,5);
    l = linearProbe(op,x,flipud(x),-2);
    t = shiftProbe(op,x,1,1);
    found(j,:) = [~isempty(p.row),~isempty([m.row;f.row]), ...
        ~isempty([l.add.row;l.scale.row;l.zero.row]),~isempty(t.row)];
end
results = array2table(found,'RowNames',names,'VariableNames', ...
    {'CausalityViolation','MemorylessViolation','LinearityViolation','ShiftViolation'});
end
