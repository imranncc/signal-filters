function w = memoryProbe(op,x,z,k)
validateattributes(x,{'double'},{'column','finite','real'})
validateattributes(z,{'double'},{'column','finite','real','size',size(x)})
validateattributes(k,{'double'},{'scalar','integer','positive','<=',numel(x)})
assert(x(k)==z(k) && ~isequal(x,z),'probe:present','Keep the current sample fixed and vary its context.')
a = op(x); b = op(z);
assert(isequal(size(a),size(x)),'probe:size','Expected one output per sample.')
w = firstMismatch(a,b,k);
end
