function checkOverlap
r = overlapDemo(false);
assert(isequal(r.rates,[120 60 120]))
assert(isequal(find(r.fast==1),(51:100:751)'))
assert(isequal(find(r.slow==1),(51:200:651)'))
assert(isequal(r.mixture,r.fast+r.slow))
assert(isequal(r.single(51:100:751),repmat([2;1],4,1)))
assert(isequal(r.single,r.mixture))
shifted = r.fast+circshift(r.slow,25);
assert(max(abs(shifted-r.single))==1)
fprintf('Component and mixture bpm %.0f %.0f %.0f, residual %.1f, shifted %.1f\n',...
    r.rates,max(abs(r.mixture-r.single)),max(abs(shifted-r.single)))
end
