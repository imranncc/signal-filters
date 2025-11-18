function [w,rows] = shiftProbe(op,x,d,radius)
% radius bounds the number of samples used on either side of the current row.
validateattributes(x,{'double'},{'column','finite','real'})
validateattributes(d,{'double'},{'integer','scalar','finite','real','nonzero'})
validateattributes(radius,{'double'},{'integer','scalar','finite','real','nonnegative'})
n = numel(x);
rows = (1+radius+max(0,d):n-radius+min(0,d))';
assert(~isempty(rows),'probe:overlap','No supported comparison remains.')
u = zeros(size(x));
dst = (1+max(0,d):n+min(0,d))';
u(dst) = x(dst-d);
a = op(u); b = op(x);
assert(isequal(size(a),size(b),size(x)),'probe:size','Expected one output per sample.')
expected = zeros(size(x));
expected(rows) = b(rows-d);
w = firstMismatch(a,expected,rows);
end
