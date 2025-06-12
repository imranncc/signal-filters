function t32
st = startStream([1 .5],[1 0 0 1 -.5 0],1);
[st,~] = acceptBlock(st,1,0);
names = {'replay','gap','invalid','invalid'};
x = {1,1,NaN,[1 1]}; offsets = [0 2 1 1];
for k=1:4
    [u,v] = acceptBlock(st,x{k},offsets(k));
    assert(isequal(u,st) && strcmp(v.status,names{k}) && isempty(v.iir))
end
[u,v] = acceptBlock(st,0,1);
assert(u.next==2 && v.iir==.5 && v.fir==.5)
end
