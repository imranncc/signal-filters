function t21
[~,s] = readDesign('force');
[m,k] = poleMargin(s);
assert(m>6e-4 && m<7e-4)
s(k,4:6) = [1 -1.01 0];
[n,j] = poleMargin(s);
assert(n<0 && k==j)
end
