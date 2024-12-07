function t29
b = [.5 .5]; s = [1 0 0 1 -.5 0];
st = startStream(b,s,2);
[~,~,st] = streamBlock(st,[1 0],0);
[f,y,st] = streamBlock(st,[0 1],1);
assert(isequal(f,[.5 .5]) && isequal(y,[.5 1]) && st.next==2)
end
