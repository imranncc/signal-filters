function test04
x = [0;1;0;-1];
assert(toneGain([x;x],[9*x;2*x],4,1,1)==2)
for hz = [.5 2]
    try
        toneGain(x,x,4,hz,1)
        error('Invalid measurement accepted')
    catch err
        assert(any(strcmp(err.identifier,{'signals:bin','signals:absent'})))
    end
end
end
