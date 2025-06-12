function st = resumeStream(snapshot,b,s,fs,labels,offset)
% In-memory checkpoints from trusted callers only.
st = snapshot.state;
assert(snapshot.version==1 && isequal(snapshot.rate,fs) && isequal(labels,snapshot.labels) ...
    && isequal(st.b,b(:)) && isequal(st.s,s) && st.next==offset, ...
    'lab:resume','Record configuration or offset changed.')
base = startStream(b,s,numel(labels));
assert(isequal(size(st.f),size(base.f)) && isequal(size(st.z),size(base.z)) ...
    && all(isfinite(st.z(:))) && all(isfinite(st.f(:))),'lab:state','Invalid delay lines.')
end
