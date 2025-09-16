function r = blinkAxes(h,v,signH)
% Independent time/amplitude pairs. Keep the two acquisition clocks separate.
validateattributes(signH,{'double'},{'real','scalar','finite'})
assert(abs(signH)==1,'blink:sign','Use +1 or -1 for horizontal polarity.')
r.horizontal = relative(h);
r.vertical = relative(v);
r.horizontal(:,2) = signH*r.horizontal(:,2);
end

function a = relative(a)
validateattributes(a,{'double'},{'2d','real','finite','ncols',2})
assert(size(a,1)>=2 && all(diff(a(:,1))>0),'blink:clock','Check sample order.')
a(:,1) = a(:,1)-a(1,1);
end
