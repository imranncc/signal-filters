function t17
s = repmat([1 0 0 1 0 0],2,1);
b = foldScales(s,[2 -3 .25]);
assert(isequal(b(:,1),[2;-.75]) && cascade(b,[1;0])'*[1;0]==-1.5)
try
    foldScales(s,[2 3])
    error('Lost terminal gain')
catch e
    assert(strcmp(e.identifier,'lab:scales'))
end
end
