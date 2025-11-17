function w = firstMismatch(a,b,rows)
% A witness names the first one-based row outside the comparison tolerance.
validateattributes(a,{'double'},{'column','nonempty','finite','real'})
validateattributes(b,{'double'},{'column','finite','real','size',size(a)})
validateattributes(rows,{'double'},{'column','nonempty','integer','positive','increasing','<=',numel(a)})
tol = 1e-12 + 1e-10*max(abs(a),abs(b));
k = find(abs(a(rows)-b(rows))>tol(rows),1);
w = struct('row',rows(k),'left',a(rows(k)),'right',b(rows(k)));
end
