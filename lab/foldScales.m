function out = foldScales(s,g)
% Interpret gains before each section and after the last.
validateattributes(s,{'double'},{'real','finite','nonempty','ncols',6,'2d'})
validateattributes(g,{'double'},{'real','finite','vector'})
n = size(s,1);
assert(numel(g)==n+1,'lab:scales','Supply one more gain than sections.')
out = s;
out(:,1:3) = s(:,1:3).*reshape(g(1:n),[],1);
out(end,1:3) = out(end,1:3)*g(end);
assert(all(isfinite(out(:))),'lab:overflow','Scale product overflow.')
end
