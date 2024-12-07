function gain = toneGain(x,y,fs,hz,seconds)
% Measure a coherent tone on the common trailing window.
validateattributes(fs,{'double'},{'scalar','integer','positive','finite'})
validateattributes(seconds,{'double'},{'scalar','integer','positive','finite'})
n = seconds*fs;
assert(isequal(size(x),size(y)) && size(x,1)>=n,'signals:window','Check length.')
assert(isscalar(hz) && hz>=0 && hz<=fs/2 && hz*seconds==round(hz*seconds), ...
    'signals:bin','Choose a coherent frequency.')
[~,a] = spectrum(x(end-n+1:end,:),fs,'half');
[~,b] = spectrum(y(end-n+1:end,:),fs,'half');
i = 1+round(hz*seconds);
assert(all(a(i,:)>1e-10),'signals:absent','Reference tone missing.')
gain = b(i,:)./a(i,:);
end
