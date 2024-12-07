function [hz,amp,phase] = spectrum(x,fs,side)
% Samples down rows, independent real channels across columns.
validateattributes(x,{'double'},{'real','finite','2d','nonempty'})
validateattributes(fs,{'double'},{'real','finite','scalar','positive'})
n = size(x,1);
assert(n>=2,'signals:rows','Supply at least two samples down rows.')
z = fft(x,[],1)/n;
switch side
    case 'full'
        hz = (-floor(n/2):ceil(n/2)-1)'*fs/n;
        z = fftshift(z,1);
    case 'half'
        hz = (0:floor(n/2))'*fs/n;
        z = z(1:numel(hz),:);
        z(2:ceil(n/2),:) = 2*z(2:ceil(n/2),:);
    otherwise
        error('signals:side','Use half or full.')
end
amp = abs(z);
phase = angle(z);
phase(amp<1e-12) = NaN;
end
