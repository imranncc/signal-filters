function [amp,phase,residual] = fitTones(x,fs,hz)
% Joint offset and sinusoid fit with phase relative to sample zero.
validateattributes(x,{'double'},{'column','real','finite'})
validateattributes(fs,{'double'},{'scalar','positive','finite','real'})
validateattributes(hz,{'double'},{'nonempty','vector','real','positive','<',fs/2})
a = 2*pi*(0:numel(x)-1)'/fs*hz(:)';
M = [ones(size(x)),cos(a),sin(a)];
assert(size(M,1)>size(M,2) && cond(M)<1e6,'lab:rank','Unresolved tones.')
b = M\x;
z = b(2:numel(hz)+1)-1i*b(numel(hz)+2:end);
amp = abs(z);
phase = angle(z);
phase(amp<1e-10) = NaN;
residual = norm(x-M*b)/sqrt(numel(x));
end
