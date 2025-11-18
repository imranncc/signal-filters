function r = linearProbe(op,x,z,c)
validateattributes(x,{'double'},{'column','finite','real'})
validateattributes(z,{'double'},{'column','finite','real','size',size(x)})
validateattributes(c,{'double'},{'scalar','finite','real'})
assert(c~=0 && c~=1 && any(x.*z~=0),'probe:weak','Use overlapping probes and a nontrivial scale.')
rows = (1:numel(x))';
a = op(x); b = op(z);
assert(isequal(size(a),size(x),size(b)),'probe:size','Expected one output per sample.')
r.add = firstMismatch(op(x+z),a+b,rows);
r.scale = firstMismatch(op(c*x),c*a,rows);
r.zero = firstMismatch(op(zeros(size(x))),zeros(size(x)),rows);
end
