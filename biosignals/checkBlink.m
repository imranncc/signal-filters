function checkBlink
r = blinkDemo(false);
assert(abs(r.horizontal(81,2)+.4)<1e-12 && r.vertical(63,2)<-.99)
assert(r.horizontal(end,1)==2 && abs(r.vertical(end,1)-1.2)<1e-12)
a = [8 -2;9 1];
b = [0 -2;1 1];
u = blinkAxes(a,a,1);
assert(isequal(u.horizontal,b) && isequal(u.vertical,b))
% A second correction would silently undo the first.
again = blinkAxes(r.horizontal,r.vertical,-1);
assert(isequal(again.horizontal(:,2),-r.horizontal(:,2)))
assert(isequal(again.vertical,r.vertical))
mixed = blinkAxes([8 -2;9 3],[30 4;31 -5],-1);
assert(isequal(mixed.vertical,[0 4;1 -5]))
assert(isequal(mixed.horizontal,[0 2;1 -3]))
irregular = blinkAxes([10 2;10.25 0;11 -1],a,-1);
assert(isequal(irregular.horizontal,[0 -2;.25 0;1 1]))
fprintf('Horizontal peak %.2f after correction, %.2f after two, vertical %.3f\n',...
    r.horizontal(81,2),again.horizontal(81,2),r.vertical(63,2))
for k = 1:2
    ids = {'blink:clock','blink:sign'};
    try
        if k==1
            blinkAxes([8 1;8 2],a,1);
        else
            blinkAxes(a,a,0);
        end
        error('Invalid trial accepted')
    catch e
        assert(strcmp(e.identifier,ids{k}))
    end
end
fprintf('Independent blink durations %.1f and %.1f s\n',r.horizontal(end,1),r.vertical(end,1))
end
