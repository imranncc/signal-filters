function [f,y,next] = streamBlock(st,x,offset)
% A rejected chunk consumes no samples. Retain the last successful state.
validateattributes(x,{'double'},{'2d','finite','real','nonempty'})
assert(isscalar(offset) && offset==st.next,'lab:offset','Gap or duplicate block.')
assert(size(x,2)==size(st.z,2),'lab:shape','Channel count changed.')
next = st;
[f,next.f] = filter(st.b,1,x,st.f,1);
y = x;
for k=1:size(st.s,1)
    [y,next.z(:,:,k)] = filter(st.s(k,1:3),st.s(k,4:6),y,st.z(:,:,k),1);
    assert(all(isfinite(y(:))),'lab:overflow','IIR output overflow.')
end
assert(all(isfinite(f(:))) && all(isfinite(next.f(:))) && all(isfinite(next.z(:))), ...
    'lab:overflow','Filter state overflow.')
next.next = st.next+size(x,1);
end
