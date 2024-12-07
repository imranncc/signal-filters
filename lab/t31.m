function t31
s = [1 0 0 1 -.5 0]; b = [1 1]; labels = ["left" "right"];
[~,~,q] = streamBlock(startStream(b,s,2),[1 0],0);
p = checkpoint(q,100,labels);
assert(isequal(q,resumeStream(p,b,s,100,labels,1)))
for k=1:4
    z = p;
    switch k
        case 1, z.labels = flip(labels);
        case 2, z.state.b(1) = 2;
        case 3, z.rate = 200;
        case 4, z.state.z(1) = NaN;
    end
    try
        resumeStream(z,b,s,100,labels,1)
        error('Invalid checkpoint accepted')
    catch e
        assert(any(strcmp(e.identifier,{'lab:resume','lab:state'})))
    end
end
end
