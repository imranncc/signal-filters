function snapshot = checkpoint(st,fs,labels)
validateattributes(fs,{'double'},{'real','scalar','positive','finite'})
assert(isstring(labels) && isrow(labels) && numel(labels)==size(st.z,2) && ...
    all(~ismissing(labels)) && all(strlength(labels)>0) && numel(unique(labels))==numel(labels), ...
    'lab:labels','Use distinct channel names.')
snapshot = struct('version',1,'state',st,'rate',fs,'labels',labels);
end
