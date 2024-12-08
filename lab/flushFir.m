function tail = flushFir(st)
% Return only the FIR convolution tail. There is no finite IIR tail.
assert(st.next>0,'lab:empty','No data to flush.')
n = numel(st.b)-1;
tail = zeros(n,size(st.f,2));
if n>0
    tail = filter(st.b,1,tail,st.f,1);
end
end
