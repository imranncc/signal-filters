function w = prefixProbe(op,x,z,last)
% Hold the prefix fixed and perturb only the future.
validateattributes(x,{'double'},{'column','finite','real'})
validateattributes(z,{'double'},{'column','finite','real','size',size(x)})
validateattributes(last,{'double'},{'scalar','integer','positive','<',numel(x)})
assert(isequal(x(1:last),z(1:last)) && ~isequal(x,z),'probe:prefix','Need equal prefixes and different futures.')
a = op(x); b = op(z);
assert(isequal(size(a),size(x)),'probe:size','Expected one output per sample.')
w = firstMismatch(a,b,(1:last)');
end
