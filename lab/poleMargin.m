function [margin,index] = poleMargin(s)
validateattributes(s,{'double'},{'real','finite','nonempty','ncols',6,'2d'})
assert(all(s(:,4)~=0),'lab:a0','Leading coefficient must be nonzero.')
radius = zeros(size(s,1),1);
for k=1:size(s,1)
    radius(k) = max([0;abs(roots(s(k,4:6)))]);
end
[r,index] = max(radius);
margin = 1-r;
end
