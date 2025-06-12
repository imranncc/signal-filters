function [f,y] = chunkReplay(b,s,x,lengths)
validateattributes(lengths,{'double'},{'integer','vector','positive','finite'})
assert(sum(lengths)==size(x,1),'lab:coverage','Block counts do not cover the record.')
st = startStream(b,s,size(x,2));
f = zeros(size(x)); y = f;
for n=lengths(:)'
    rows = st.next+(1:n);
    [f(rows,:),y(rows,:),st] = streamBlock(st,x(rows,:),st.next);
end
end
