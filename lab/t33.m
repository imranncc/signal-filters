function t33
x = [2;3;4]; b = [1 0 -.5];
[f,~,st] = streamBlock(startStream(b,[1 0 0 1 -.5 0],1),x,0);
assert(isequal([f;flushFir(st)],conv(x,b(:))) && st.next==3)
end
