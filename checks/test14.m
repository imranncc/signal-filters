function test14
r = demoSignals;
assert(isequal(size(r),[5 5]) && isequal(r(:,5),[1.75;.8;.8;7.5;4.5]))
assert(all(r(:,3:4)<.0011,'all'))
end
