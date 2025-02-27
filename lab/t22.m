function t22
[~,s] = readDesign('eeg');
g = rateCheck(s,200,500,50);
assert(g(1)<.001 && g(2)>.99)
end
