function r = compareTraces(x,fs,b,sos,keep,reject)
% Reserve the last 20 seconds for measurement.
assert(size(x,1)>=40*fs && size(x,1)-20*fs>=numel(b)-1, ...
    'signals:settle','Leave room for startup.')
r.raw = x;
r.fs = fs;
r.time = (0:size(x,1)-1)'/fs;
r.fir = firTrace(b,x);
r.iir = cascade(sos,x);
r.delaySamples = (numel(b)-1)/2;
assert(max(abs(b(:)-flip(b(:))))<1e-10, ...
    'signals:symmetry','Delay requires symmetric taps.')
for key = {'fir','iir'}
    y = r.(key{1});
    r.gain.(key{1}) = [toneGain(x,y,fs,keep,20);toneGain(x,y,fs,reject,20)];
end
end
