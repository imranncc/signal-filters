function r = forceCase
% Two harmonics on a static load with a fast contaminant.
fs = 100;
t = (0:320*fs-1)'/fs;
x = 4 + cos(2*pi*1.5*t) + .35*cos(2*pi*3*t) + .2*sin(2*pi*16*t);
[b,sos] = readDesign('force');
r = compareTraces(x,fs,b,sos,1.5,16);
end
