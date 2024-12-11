function test03
s = [2 0 0 2 -1 0;3 0 0 1 0 0];
assert(isequal(cascade(s,[1;0;0]),[3;1.5;.75]))
try
    cascade([1 0 0 1 -1 0],[1;0])
    error('Accepted a marginal pole')
catch err
    assert(strcmp(err.identifier,'signals:pole'))
end
end
