function [f,a] = windowSpectrum(x,fs,nfft,kind)
% Normalize by the observed window sum even when padding.
validateattributes(x,{'double'},{'column','finite','real','nonempty'})
validateattributes(fs,{'double'},{'positive','finite','real','scalar'})
n = numel(x);
validateattributes(nfft,{'double'},{'scalar','finite','integer','>=',n})
assert(n>=4,'lab:length','Need at least four observations.')
switch kind
    case 'rect'
        w = ones(n,1);
    case 'hann'
        w = .5-.5*cos(2*pi*(0:n-1)'/n);
    otherwise
        error('lab:window','Expected rect or hann.')
end
z = fft(w.*x,nfft)/sum(w);
f = (0:floor(nfft/2))'*fs/nfft;
a = abs(z(1:numel(f)));
a(2:ceil(nfft/2)) = 2*a(2:ceil(nfft/2));
end
